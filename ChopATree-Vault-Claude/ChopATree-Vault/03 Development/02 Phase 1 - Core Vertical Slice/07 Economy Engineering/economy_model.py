#!/usr/bin/env python3
"""Chop A Tree economy model: the one source of every value, plus checks and simulation.

Calculation only. This file is NOT game code and changes nothing in Roblox.
Run:  python3 economy_model.py            (prints the report tables, exits non-zero on a failed check)
Uses only the Python standard library. All randomness is seeded, so results repeat exactly.

Source tags used in comments:
  [MG]   approved in Master Guide v1.4 / owner decisions
  [SET]  decided on 2026-12-25 under the owner's economy-value delegation
  [ASM]  assumption used only by the simulation, never a game value
"""
import itertools, math, random, statistics, sys

# ------------------------------------------------------------------ approved anchors [MG]
TIERS = range(1, 7)
def base_rate(t):  return 125 ** (t - 1)                 # coins/s, Common Small
def tree_hp(t):    return 50 * 3 ** (t - 1)
def axe_damage(a): return 10 * 3 ** (a - 1)
SWING = 0.6
AXE_PRICE = [0, 2_000, 970_000, 7_300_000_000, 9_700_000_000_000, 2_300_000_000_000_000]
# NOT ACTIVE. Alternative set that restores the approved pacing days; needs the owner's yes,
# because the prices above are recorded as final [MG D50]. Amber is held at the 5Qa price limit.
AXE_PRICE_OPTION_B = [0, 2_000, 970_000, 27_000_000_000, 22_000_000_000_000, 5_000_000_000_000_000]
def expansion_price(n): return round(3_000_000 * 1.9 ** n)   # n = 0..9
PLOT_START, PLOT_STEP, EXPANSIONS = 4, 2, 10
OFFLINE_BASE_H = 8
COIN_CAP = 9_000_000_000_000_000
PRICE_CAP = 5_000_000_000_000_000
INCOME_CEILING = 40.0
WEATHER_LUCK = {"Windborne": 1.5, "Gilded": 2.0, "Stormbark": 4.0, "Crimson": 7.0}
SIZES = [("Small", 1.0, 80.0), ("Medium", 1.5, 15.0), ("Large", 2.5, 4.5), ("Gigantic", 5.0, 0.5)]
TOTEM_BONUS = [0.20, 0.30, 0.45, 0.60, 0.80, 1.00]
TOTEM_NAMES = ["Mossroot Idol", "Emberleaf Pillar", "Sunscar Obelisk", "Glimmervault Spire",
               "Moonwhisper Shrine", "Seraph Crown"]
WALK_BASE, WALK_CAP, SP_HALF = 16, 48, 40_000
PACKS_ROBUX = [50, 100, 300, 500, 1000]

# ------------------------------------------------------------------ decided values [SET]
#            name        spawn%  income  hp
RARITY = [("Common",     61.0,   1.00,   1.00),
          ("Uncommon",   25.0,   1.25,   1.25),
          ("Rare",       10.0,   1.75,   1.50),
          ("Legendary",   3.0,   2.50,   2.00),
          ("Mythical",    0.9,   3.50,   3.00),
          ("Secret",      0.1,   5.00,   4.00)]
# income multiplier per rarity. Common column = the approved D24 values.
MUTATION = {
    "Windborne": [1.50, 1.55, 1.60, 1.65, 1.70, 1.75],
    "Gilded":    [2.00, 2.10, 2.20, 2.30, 2.40, 2.50],
    "Stormbark": [3.00, 3.20, 3.40, 3.60, 3.80, 4.00],
    "Crimson":   [4.00, 4.30, 4.60, 4.90, 5.20, 5.50],
    "Notorious": [1.25, 1.30, 1.35, 1.40, 1.45, 1.50],
}
CELESTIAL_MULT, COLOSSAL_BASE, COLOSSAL_SIZE = 2.5, 3.0, 5.0    # 3 x 5 x 2.5 = 37.5 [MG anchor]
# weather: chance that each one starts on a 5-minute roll; rarest wins a tie
WEATHER_ROLL_MIN = 5
WEATHER = [("Crimson",   1 - 0.8 ** (1 / 12)),   # Bloodmoon: exactly 20% per hour [MG D26]
           ("Stormbark", 0.06), ("Gilded", 0.12), ("Windborne", 0.25)]
STRIKE_CHANCE = 0.25          # [MG]
STRIKE_AREA_MIN = 5           # [MG]
# six permanent hauling levels: price, speed points per 1 s haul, starting walk speed
SPEED = [(0, 1, 16), (36_000_000, 2, 17), (200_000_000, 5, 18), (900_000_000, 12, 19),
         (4_000_000_000, 30, 20), (18_000_000_000, 80, 21), (90_000_000_000, 240, 22)]
TOTEM_PAYBACK_H = [2, 3, 4, 5, 6, 6]
TOTEM_PRICE = [8_600, 2_400_000, 610_000_000, 130_000_000_000, 25_000_000_000_000, 4_000_000_000_000_000]
TOTEM_COOLDOWN_H = [2, 3, 4, 6, 8, 12]
TOTEM_MAX_COPIES = 2
TOTEM_TREES = 6               # trees one totem is priced against [ASM for coverage]
OFFLINE_EXT_H = {5: 1, 6: 2}  # [MG] largest one counts, they do not add [SET]
# coin packs: hours of current passive income
# "9 hours" [MG D52] is the 300 R pack; every pack scales evenly from it (100 R = 3 hours)
PACK_HOURS = {r: 9.0 * r / 300 for r in PACKS_ROBUX}
PACK_FLOOR = {r: 30_000 * r // 50 for r in PACKS_ROBUX}     # old approved 30,000 at 50 R
GOAL_DAILY_MIN, GOAL_DAILY_COUNT, GOAL_WEEKLY_MIN = 10, 3, 60      # minutes of own income
INDEX_REWARD_MIN = {25: 30, 50: 60, 75: 120, 100: 240}
COLOSSAL_SHARED_MIN, COLOSSAL_BONUS_MIN, COLOSSAL_MIN_SHARE = 10, 20, 0.05
CARRY_SLOW_PER_TIER = 0.04

# ------------------------------------------------------------------ formulas
THEFT_PAIR_MINUTES = 30        # [SET] anti-farming: one counted theft per pair of players in this window
def theft_counts(counted, thief, victim, now_min):
    """counted: dict pair -> minute of the last counted theft. Updates it and says if this theft counts."""
    pair = frozenset((thief, victim))
    if len(pair) < 2 or now_min - counted.get(pair, -10**9) < THEFT_PAIR_MINUTES: return False
    counted[pair] = now_min
    return True

def plot_income(plot, axe, owned, gated=True):
    """plot: (tier, rarity index, size multiplier, mutations). The x40 ceiling includes the totem bonus."""
    def parts(tr, bonus):
        t, ri, sm, muts = tr
        return base_rate(paying_tier(t, axe) if gated else t) * tree_multiplier(ri, sm, muts, bonus)
    rows = sorted(plot, key=lambda tr: parts(tr, 0.0), reverse=True)
    left = {t: TOTEM_TREES * owned[t] for t in TIERS}   # each totem covers up to 6 trees of its tier
    total = 0.0
    for tr in rows:
        t = tr[0]
        covered = left[t] > 0
        if covered: left[t] -= 1
        total += parts(tr, TOTEM_BONUS[t - 1] if covered else 0.0)
    return total

def chop_allowed(axe_tier, tree_t):            # [SET] rule 1
    return axe_tier >= tree_t - 1
def paying_tier(tree_t, owner_axe):            # [SET] rule 2
    return min(tree_t, owner_axe)
def tree_multiplier(rarity_i, size_m, mutations=(), totem_bonus=0.0):
    m = RARITY[rarity_i][2] * size_m
    for name in set(mutations):                # the same mutation never counts twice
        m *= MUTATION[name][rarity_i]
    return min(INCOME_CEILING, m * (1 + totem_bonus))
def tree_income(tree_t, owner_axe, rarity_i, size_m, mutations=(), totem_bonus=0.0):
    return base_rate(paying_tier(tree_t, owner_axe)) * tree_multiplier(rarity_i, size_m, mutations, totem_bonus)
def size_odds(luck=1.0):
    w = [p * (1 if i == 0 else luck) for i, (_, _, p) in enumerate(SIZES)]
    return [x / sum(w) for x in w]
def walk_speed(level, sp):
    base = SPEED[level][2]
    return base + (WALK_CAP - base) * sp / (sp + SP_HALF)
def carry_speed(level, sp, stump_tier):
    return walk_speed(level, sp) * (1 - CARRY_SLOW_PER_TIER * stump_tier)
def haul_points(level, paid_mult=1):
    return SPEED[level][1] * max(1, paid_mult)
def pack_coins(robux, income_per_s):
    return max(PACK_FLOOR[robux], math.floor(income_per_s * PACK_HOURS[robux] * 3600))
def offline_coins(income_per_s, seconds_away, cap_h=OFFLINE_BASE_H):
    return math.floor(income_per_s * max(0, min(seconds_away, cap_h * 3600)))
def add_coins(balance, amount):
    return min(COIN_CAP, balance + amount)
def reward_coins(minutes, income_per_s, axe_tier):
    return math.floor(minutes * 60 * max(income_per_s, base_rate(axe_tier)))
def colossal_coins(income_per_s, axe_tier, my_damage, top_damage, event_hp):
    if event_hp <= 0 or my_damage / event_hp < COLOSSAL_MIN_SHARE: return 0
    bonus = COLOSSAL_BONUS_MIN * min(1.0, my_damage / top_damage)
    return reward_coins(COLOSSAL_SHARED_MIN + bonus, income_per_s, axe_tier)
def format_short(n):
    for v, s in ((1e15, "Qa"), (1e12, "T"), (1e9, "B"), (1e6, "M"), (1e3, "K")):
        if n >= v: return f"{n / v:.3g}{s}"
    return f"{n:.3g}"

# ------------------------------------------------------------------ integrity checks
CHECKS = []
def check(name, ok):
    CHECKS.append((name, bool(ok)))

def run_checks():
    check("rarity odds total 100%", abs(sum(r[1] for r in RARITY) - 100) < 1e-9)
    check("size odds total 100%", abs(sum(s[2] for s in SIZES) - 100) < 1e-9)
    check("every luck level keeps size odds at 100%", all(abs(sum(size_odds(l)) - 1) < 1e-12 for l in (1, 1.5, 2, 4, 7)))
    check("x2 luck odds match the approved disclosure 66.7/25/7.5/0.8",
          [round(100 * p, 1) for p in size_odds(2)] == [66.7, 25.0, 7.5, 0.8])
    for col, label in ((1, "spawn chance falls"), (2, "income rises"), (3, "HP rises or holds")):
        seq = [r[col] for r in RARITY]
        ok = all(b < a for a, b in zip(seq, seq[1:])) if col == 1 else all(b >= a for a, b in zip(seq, seq[1:]))
        check(f"rarity ladder: {label}", ok)
    check("mutation matrix: Common column equals approved D24",
          [MUTATION[n][0] for n in ("Windborne", "Gilded", "Stormbark", "Crimson", "Notorious")] == [1.5, 2, 3, 4, 1.25])
    check("mutation matrix never falls as rarity rises", all(list(v) == sorted(v) and len(v) == 6 for v in MUTATION.values()))
    combos, worst = 0, 0.0
    names = list(MUTATION)
    for ri, (_, sm, _), k, tb in itertools.product(range(6), SIZES, range(len(names) + 1), [0] + TOTEM_BONUS):
        for muts in itertools.combinations(names, k):
            m = tree_multiplier(ri, sm, muts, tb); combos += 1; worst = max(worst, m)
            if not (math.isfinite(m) and m >= 1): check(f"finite multiplier {ri} {muts}", False)
    check(f"{combos:,} multiplier combinations never exceed x40", worst <= INCOME_CEILING)
    big = [(6, 5, 5.0, ("Crimson",))] * 24
    check("plot income with totems never passes x40 per tree",
          plot_income(big, 6, [0] * 6 + [2]) == 24 * 40 * base_rate(6))
    seen = {}
    check("two friends can count only one theft per 30 minutes",
          [theft_counts(seen, "B", "A", 0), theft_counts(seen, "A", "B", 5), theft_counts(seen, "B", "A", 31)] == [True, False, True])
    check("a second counted theft needs a different pair", theft_counts(seen, "C", "B", 32))
    check("one pack gives exactly 9 hours", 9.0 in PACK_HOURS.values())
    check("Colossal specimen equals the approved x37.5", COLOSSAL_BASE * COLOSSAL_SIZE * CELESTIAL_MULT == 37.5)
    check("duplicate mutation does not stack", tree_multiplier(0, 1, ("Gilded", "Gilded")) == 2.0)
    check("Bloodmoon is exactly 20% per hour", abs(1 - (1 - WEATHER[0][1]) ** 12 - 0.20) < 1e-12)
    prices = [p for p, _, _ in SPEED]
    check("speed prices rise", all(b > a for a, b in zip(prices[1:], prices[2:])))
    check("speed output rises", all(b[1] > a[1] for a, b in zip(SPEED, SPEED[1:])))
    check("level 6 output equals the old maximum 40 x 6 = 240/s", SPEED[6][1] == 240)
    check("six-level total price within 1% of the old 113.3B", abs(sum(prices) / 113_325_000_000 - 1) < 0.01)
    check("walk speed never reaches 48", all(walk_speed(l, sp) < 48 for l in range(7) for sp in (0, 1e3, 1e6, 1e12)))
    check("walk speed rises with level at any speed points",
          all(walk_speed(l + 1, sp) > walk_speed(l, sp) for l in range(6) for sp in (0, 5e4, 1e7)))
    check("every price is at or under 5Qa", max(prices + TOTEM_PRICE + AXE_PRICE + AXE_PRICE_OPTION_B + [expansion_price(9)]) <= PRICE_CAP)
    check("totem prices rise", all(b > a for a, b in zip(TOTEM_PRICE, TOTEM_PRICE[1:])))
    check("totem cooldown starts at 2h and rises", TOTEM_COOLDOWN_H[0] == 2 and all(b > a for a, b in zip(TOTEM_COOLDOWN_H, TOTEM_COOLDOWN_H[1:])))
    for i in range(6):
        exact = TOTEM_PAYBACK_H[i] * 3600 * TOTEM_TREES * base_rate(i + 1) * TOTEM_BONUS[i]
        check(f"totem {i+1} price within 3% of its payback formula", abs(TOTEM_PRICE[i] / exact - 1) < 0.03)
    check("pack hours rise with price", all(PACK_HOURS[a] < PACK_HOURS[b] for a, b in zip(PACKS_ROBUX, PACKS_ROBUX[1:])))
    check("bigger pack is never worse value per Robux",
          all(PACK_HOURS[b] / b >= PACK_HOURS[a] / a - 1e-9 for a, b in zip(PACKS_ROBUX, PACKS_ROBUX[1:])))
    check("balance never passes the cap", add_coins(COIN_CAP - 1, 10 ** 20) == COIN_CAP)
    check("negative time away pays nothing", offline_coins(100, -5) == 0)
    check("offline pay stops at the cap", offline_coins(10, 10 ** 9) == 10 * 8 * 3600)
    check("income gate: a high-tier tree pays your axe tier",
          tree_income(6, 1, 0, 1) == 1 and tree_income(6, 6, 0, 1) == base_rate(6))
    check("chop gate: one tier above your axe at most", chop_allowed(2, 3) and not chop_allowed(2, 4))
    check("Colossal reward needs 5% damage", colossal_coins(100, 3, 4, 50, 100) == 0 and colossal_coins(100, 3, 5, 50, 100) > 0)
    check("paid speed multiplies points per haul only", haul_points(3, 8) == 96 and haul_points(3, 1) == 12)
    check("pack is value per Robux equal for all five", len({round(PACK_HOURS[r] / r, 9) for r in PACKS_ROBUX}) == 1)

# ------------------------------------------------------------------ simulation [ASM]
PROFILES = {   # efficiency, stumps lost, minutes day 1, minutes later, play every N days  [MG 5.11]
    "Slow":    (0.50, 0.25, 25, 20, 2),
    "Average": (0.70, 0.15, 45, 30, 1),
    "Active":  (0.90, 0.10, 90, 60, 1),
}
LOOP_S = [26, 36, 46, 56, 67, 77]          # seconds per tree before efficiency [MG range]
NOTORIOUS_RATE = 0.03                      # share of delivered stumps stolen twice or more
HAUL_SHARE = 0.10                          # share of play time spent hauling
COLOSSAL_PER_PLAY_HOUR = 0.4               # Colossal events a player joins

def simulate(profile, seed, *, full=True, rule="gates", days=60, pack=None, pack_day=None,
             totems=True, weather=True, rarity=True, size=True, lost=None):
    eff, lost_p, first, later, every = PROFILES[profile]
    if lost is not None: lost_p = lost
    rng = random.Random(seed)
    coins, axe, level, exp, sp, now = 0.0, 1, 0, 0, 0.0, 0.0
    plot, owned, ready_at, got = [], [0] * 7, {}, {}
    struck, weather_clock, last_end = None, 0.0, None

    def tree_value(tr, axe_now):
        t, ri, sm, muts = tr
        return base_rate(paying_tier(t, axe_now) if rule != "none" else t) * tree_multiplier(ri, sm, muts)

    def income():
        return plot_income(plot, axe, owned, gated=(rule != "none"))

    day = 0
    while day < days and 6 not in got:
        day += 1
        if every > 1 and (day - 1) % every: continue
        if last_end is not None:
            ext = max([OFFLINE_EXT_H.get(t, 0) for t in TIERS if owned[t]] or [0])
            coins = add_coins(coins, offline_coins(income(), (day - 1) * 86400 - last_end, OFFLINE_BASE_H + ext))
        if full:
            coins = add_coins(coins, reward_coins(GOAL_DAILY_MIN * GOAL_DAILY_COUNT, income(), axe) if income() else 0)
            if day % 7 == 0 and income(): coins = add_coins(coins, reward_coins(GOAL_WEEKLY_MIN, income(), axe))
        if pack and day == pack_day: coins = add_coins(coins, pack_coins(pack, income()))
        length = (first if day == 1 else later) * 60
        t_in = 0.0
        while t_in < length and 6 not in got:
            # which biome to farm
            if rule == "none":
                farm = max(t for t in TIERS if tree_hp(t) / axe_damage(axe) * SWING <= 90)
            elif rule == "ahead":
                farm = min(6, axe + 1)
            else:
                farm = axe
            extra_chop = max(0.0, (tree_hp(farm) - tree_hp(axe)) / axe_damage(axe) * SWING)
            dt = LOOP_S[farm - 1] / eff + extra_chop
            t_in += dt; now += dt; weather_clock += dt
            coins = add_coins(coins, income() * dt)
            sp += haul_points(level) * dt * HAUL_SHARE
            if full and rng.random() < COLOSSAL_PER_PLAY_HOUR * dt / 3600 and axe >= 2:
                coins = add_coins(coins, reward_coins(COLOSSAL_SHARED_MIN + COLOSSAL_BONUS_MIN * 0.6, income(), axe))
            while weather_clock >= WEATHER_ROLL_MIN * 60:
                weather_clock -= WEATHER_ROLL_MIN * 60
                if full and weather:
                    for name, p in WEATHER:
                        if rng.random() < p:
                            if rng.random() < STRIKE_CHANCE: struck = (name, now + STRIKE_AREA_MIN * 60)
                            break
            if rng.random() >= lost_p:
                ri, sm, muts = 0, 1.0, ()
                luck = 1.0
                if full:
                    if rarity:
                        ri = rng.choices(range(6), [r[1] for r in RARITY])[0]
                    m = []
                    if struck and now <= struck[1]:
                        m.append(struck[0]); luck = WEATHER_LUCK[struck[0]]; struck = None
                    if weather and rng.random() < NOTORIOUS_RATE: m.append("Notorious")
                    if size:
                        sm = SIZES[rng.choices(range(4), size_odds(luck))[0]][1]
                    muts = tuple(m)
                tr = (farm, ri, sm, muts)
                cap = PLOT_START + PLOT_STEP * exp
                if len(plot) < cap: plot.append(tr)
                else:
                    worst = min(range(len(plot)), key=lambda i: (tree_value(plot[i], axe), plot[i][0]))
                    if (tree_value(tr, axe), tr[0]) > (tree_value(plot[worst], axe), plot[worst][0]):
                        plot[worst] = tr
            # buying: axe first; other things only if at most 25% of the next axe price
            while axe < 6 and coins >= AXE_PRICE[axe]:
                coins -= AXE_PRICE[axe]; axe += 1
                got[axe] = (day, round(now / 60))
            if axe < 6:
                limit = 0.25 * AXE_PRICE[axe]
                while exp < EXPANSIONS and len(plot) >= PLOT_START + PLOT_STEP * exp \
                        and expansion_price(exp) <= limit and coins >= expansion_price(exp):
                    coins -= expansion_price(exp); exp += 1
                while level < 6 and SPEED[level + 1][0] <= limit and coins >= SPEED[level + 1][0]:
                    coins -= SPEED[level + 1][0]; level += 1
                if full and totems:
                    for t in range(1, axe + 1):
                        if owned[t] < TOTEM_MAX_COPIES and TOTEM_PRICE[t - 1] <= limit and coins >= TOTEM_PRICE[t - 1] \
                                and (day - 1) * 86400 + t_in >= ready_at.get(t, 0) and sum(1 for tr in plot if tr[0] == t) > owned[t] * TOTEM_TREES:
                            coins -= TOTEM_PRICE[t - 1]; owned[t] += 1; ready_at[t] = (day - 1) * 86400 + t_in + TOTEM_COOLDOWN_H[t - 1] * 3600
        last_end = (day - 1) * 86400 + t_in
    return {"got": got, "income": income(), "walk": walk_speed(level, sp), "level": level,
            "plot": len(plot), "totems": sum(owned), "days": day}

def summary(profile, runs=200, **kw):
    out = {}
    res = [simulate(profile, 1000 + i, **kw) for i in range(runs)]
    for axe in (2, 3, 4, 5, 6):
        d = sorted(r["got"].get(axe, (999, 0))[0] for r in res)
        out[axe] = (d[len(d) // 10], int(statistics.median(d)), d[(9 * len(d)) // 10])
    return out

def fmt(c): return " | ".join(f"{m} ({lo}-{hi})" for lo, m, hi in (c[a] for a in (2, 3, 4, 5, 6)))

def report(runs=200):
    print("## Day each axe is reached: median (10th-90th percentile)\n")
    print("| Scenario | Stone | Arcane | Obsidian | Supreme | Amber |\n|---|---|---|---|---|---|")
    def row(label, profile, **kw):
        print(f"| {label} | {fmt(summary(profile, runs, **kw))} |", flush=True)
    for p in PROFILES:
        row(f"{p}, reference (Common Small only, v1.4 method)", p, full=False)
    for p in PROFILES:
        row(f"{p}, FULL new values", p)
    row("Average, always farms one biome ahead", "Average", rule="ahead")
    row("Average, NO gates (why the two rules are needed)", "Average", rule="none")
    final = list(AXE_PRICE)
    AXE_PRICE[:] = AXE_PRICE_OPTION_B
    for p in PROFILES:
        row(f"{p}, FULL values with OPTION B prices (not active)", p)
    AXE_PRICE[:] = final
    print("\n## Sensitivity (Average player)\n")
    print("| Change | Stone | Arcane | Obsidian | Supreme | Amber |\n|---|---|---|---|---|---|")
    row("No rarity multipliers", "Average", rarity=False)
    row("No size roll", "Average", size=False)
    row("No weather or mutations", "Average", weather=False)
    row("No totems", "Average", totems=False)
    row("Loses 40% of stumps", "Average", lost=0.40)
    row("Loses no stumps", "Average", lost=0.0)
    print("\n## Coin packs: Average player buys one pack once\n")
    print("| Pack and day bought | Stone | Arcane | Obsidian | Supreme | Amber |\n|---|---|---|---|---|---|")
    for day in (3, 10):
        for robux in PACKS_ROBUX:
            row(f"{robux} R ({PACK_HOURS[robux]} h) on day {day}", "Average", pack=robux, pack_day=day)
    keep = dict(PACK_HOURS)
    PACK_HOURS.update({r: 9.0 * r / 50 for r in PACKS_ROBUX})      # 9 h on the 50 R pack
    for day in (3, 10):
        row(f"REJECTED option: 1000 R = 180 h on day {day}", "Average", pack=1000, pack_day=day)
    PACK_HOURS.clear(); PACK_HOURS.update(keep)

def tables():
    print("\n## Derived tables\n")
    avg_r = sum(r[1] / 100 * r[2] for r in RARITY)
    avg_s = sum(p * m for p, (_, m, _) in zip(size_odds(), SIZES))
    print(f"Average rarity multiplier x{avg_r:.3f}; average size x{avg_s:.3f}; average wild tree x{avg_r*avg_s:.2f}")
    per_hour, miss = {}, 1.0
    for name, p in WEATHER:
        per_hour[name] = 12 * miss * p; miss *= 1 - p
    total = sum(per_hour.values())
    print("Weather events per hour: " + ", ".join(f"{k} {v:.2f}" for k, v in per_hour.items()) +
          f"; total {total:.2f}; strikes per player per hour {total*STRIKE_CHANCE:.2f}")
    print("\n| Rarity | 1 in N spawns | median wait | 9 of 10 see one within | 99 of 100 within |\n|---|---|---|---|---|")
    for name, pct, _, _ in RARITY[2:]:
        p = pct / 100
        q = lambda c: math.ceil(math.log(1 - c) / math.log(1 - p))
        print(f"| {name} | {1/p:,.0f} | {q(.5):,} trees | {q(.9):,} | {q(.99):,} |")
    print("\n| Level | Price | Points per haul | Walk at 0 pts | Minutes of hauling to walk 36 | with 8x boost |\n|---|---|---|---|---|---|")
    for l, (price, out, base) in enumerate(SPEED):
        need = SP_HALF * (36 - base) / (48 - 36)
        print(f"| {l} | {format_short(price) if price else 'Free'} | {out} | {base} | {need/out/60:,.0f} | {need/out/8/60:,.1f} |")
    print("\n| Totem | Price | Bonus | Cooldown | Pays back (6 average trees) |\n|---|---|---|---|---|")
    for i in range(6):
        pay = TOTEM_PRICE[i] / (TOTEM_TREES * base_rate(i + 1) * avg_r * avg_s * TOTEM_BONUS[i]) / 3600
        print(f"| {TOTEM_NAMES[i]} | {format_short(TOTEM_PRICE[i])} | +{TOTEM_BONUS[i]:.0%} | {TOTEM_COOLDOWN_H[i]} h | {pay:.1f} h |")
    print("\n| Player stage | Income/s (24 average trees) | 50 R | 100 R | 300 R | 500 R | 1000 R | Seconds to fill 9Qa |\n|---|---|---|---|---|---|---|---|")
    for t in TIERS:
        inc = 24 * avg_r * avg_s * base_rate(t)
        print(f"| Tier {t} | {format_short(inc)} | " + " | ".join(format_short(pack_coins(r, inc)) for r in PACKS_ROBUX) +
              f" | {format_short(COIN_CAP/inc)} |")

def pack_fits(robux, income_per_s, balance):   # [SET] do not sell a pack that would be clipped
    return balance + pack_coins(robux, income_per_s) <= COIN_CAP

if __name__ == "__main__":
    run_checks()
    failed = [n for n, ok in CHECKS if not ok]
    print(f"## Integrity checks: {len(CHECKS)-len(failed)} passed, {len(failed)} failed\n")
    for n, ok in CHECKS: print(f"- {'PASS' if ok else 'FAIL'}: {n}")
    tables()
    if "--no-sim" not in sys.argv:
        report(int(sys.argv[sys.argv.index('--runs') + 1]) if '--runs' in sys.argv else 200)
    sys.exit(1 if failed else 0)
