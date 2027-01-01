#!/usr/bin/env python3
"""Chop A Tree economy model: the one source of every value, plus checks and simulation.

Calculation only. This file is NOT game code and changes nothing in Roblox.
Focused non-combat helper tests: python -m unittest -v test_economy_noncombat.py
The full report prints deterministic progression scenarios. These are model outputs, not playtest evidence, and must be rerun after any finalized input changes.
Uses only the Python standard library. Simulation randomness is seeded for repeatability.

Source tags used in comments:
  [MG]        approved in Master Guide v1.4 / owner decisions
  [DELEGATED] finalized design/economy value recorded in Master Guide v1.4 / Decisions;
              this calculation model is not Roblox runtime implementation
  [ASM]       assumption used only by the simulation, never a game value
  [D90]       delegated pet acquisition/passive rules and their explicit model assumptions
"""
import itertools, math, random, statistics, sys

# ------------------------------------------------------------------ approved anchors [MG]
TIERS = range(1, 7)
def base_rate(t):  return 10 ** (t - 1)                  # coins/s, Common Small [D80 tier ratio 10]
def tree_hp(t):    return 50 * 3 ** (t - 1)
def axe_damage(a): return 10 * 3 ** (a - 1)
SWING = 0.6
AXE_PRICE = [0, 2_000, 77_600, 46_720_000, 4_966_400_000, 94_208_000_000]  # [D80] ratio-scaled from D50 prices
# NOT ACTIVE. Alternative set that restores the approved pacing days; needs the owner's yes,
# because the prices above are recorded as final [MG D50]. Amber is held at the 5Qa price limit.
AXE_PRICE_OPTION_B = [0, 2_000, 970_000, 27_000_000_000, 22_000_000_000_000, 5_000_000_000_000_000]
# D69 capacity + D70 progression-priced expansion schedule.
# Static price data only; this calculation model does not execute purchases.
PLOT_START, PLOT_STEP, EXPANSIONS = 8, 4, 8
EXPANSION_EXPECTED_AXE_TIERS = (2, 2, 3, 3, 4, 5, 6, 6)
EXPANSION_TARGET_AFFORD_MINUTES = (4, 4, 6, 6, 8, 10, 12, 12)
EXPANSION_PRICES = (
    19_000, 19_000, 580_000, 720_000,
    12_000_000, 170_000_000,
    2_300_000_000, 2_600_000_000,  # [D80] re-derived from the model with tier ratio 10
)

def round_significant_half_up(value, digits=2):
    if isinstance(value, bool) or not isinstance(value, (int, float)) or not math.isfinite(value) or value <= 0:
        raise ValueError("value must be finite and positive")
    if isinstance(digits, bool) or not isinstance(digits, int) or not 1 <= digits <= 6:
        raise ValueError("digits must be an integer from 1 to 6")
    step = 10 ** (math.floor(math.log10(value)) - digits + 1)
    return int(math.floor(value / step + 0.5) * step)

def expansion_price_details():
    rows = []
    for index, (axe_tier, target_minutes) in enumerate(zip(EXPANSION_EXPECTED_AXE_TIERS, EXPANSION_TARGET_AFFORD_MINUTES)):
        capacity_before = PLOT_START + PLOT_STEP * index
        current_plot_income = capacity_before * base_rate(axe_tier)
        raw_price = current_plot_income * target_minutes * 60
        # The 25% next-axe ceiling protects early progression; Tier 6 has no next axe.
        axe_priority_ceiling = 0.25 * AXE_PRICE[axe_tier] if axe_tier < 6 else math.inf
        capped_price = min(raw_price, axe_priority_ceiling)
        price = round_significant_half_up(capped_price, 2)
        incremental_income = PLOT_STEP * base_rate(axe_tier)
        rows.append({
            "upgrade": index + 1,
            "capacity_before": capacity_before,
            "capacity_after": capacity_before + PLOT_STEP,
            "axe_tier": axe_tier,
            "target_affordability_minutes": target_minutes,
            "raw_price": raw_price,
            "axe_priority_ceiling": axe_priority_ceiling,
            "price": price,
            "affordability_minutes": price / current_plot_income / 60,
            "marginal_payback_minutes": price / incremental_income / 60,
        })
    return rows

def derive_expansion_prices():
    return tuple(row["price"] for row in expansion_price_details())

def expansion_price(n):
    if isinstance(n, bool) or not isinstance(n, int) or not 0 <= n < len(EXPANSION_PRICES):
        return None
    return EXPANSION_PRICES[n]
OFFLINE_BASE_H = 8
COIN_CAP = 9_000_000_000_000_000
PRICE_CAP = 5_000_000_000_000_000
INCOME_CEILING = 40.0
COLOSSAL_INCOME_CEILING = 80.0
COLOSSAL_BASE_MULTIPLIERS = (3.00, 3.25, 3.50, 3.75, 4.00, 4.25)
CELESTIAL_MULT = 2.50
PET_MUTATION = {
    "Mossbound": 1.10, "Rootsong": 1.20, "Aurora Veil": 1.15,
    "Stoneheart": 1.25, "Tempest Crown": 1.25, "Phoenix Ash": 1.25,
    "Starlit Bloom": 1.30, "Eclipse Mark": 1.25, "Breathfire": 1.35,
}
PET_MUTATION_TARGETS = {"Rare": 0.35, "Mythical": 0.42, "Secret": 0.50}
PET_MUTATION_ROSTER = (
    ("Mossback Toad", "Rare", "Mossbound", 15),
    ("Aurora Serpent", "Rare", "Aurora Veil", 18),
    ("Moonfire Phoenix", "Mythical", "Phoenix Ash", 20),
    ("Eclipse Sovereign", "Mythical", "Eclipse Mark", 22),
    ("Celestial Kirin", "Mythical", "Starlit Bloom", 30),
    ("Worldroot Guardian", "Secret", "Rootsong", 30),
    ("Elderstone Behemoth", "Secret", "Stoneheart", 30),
    ("Stormcrest Eagle", "Secret", "Tempest Crown", 30),
    ("Voidbloom Dragon", "Secret", "Breathfire", 20),
)
# D90: strongest mutation-only six-pet loadout uses four Secret and two Mythical sources.
PET_MUTATION_TEAM = (
    ("Worldroot Guardian", "Secret", "Rootsong", 30),
    ("Elderstone Behemoth", "Secret", "Stoneheart", 30),
    ("Stormcrest Eagle", "Secret", "Tempest Crown", 30),
    ("Voidbloom Dragon", "Secret", "Breathfire", 20),
    ("Moonfire Phoenix", "Mythical", "Phoenix Ash", 20),
    ("Celestial Kirin", "Mythical", "Starlit Bloom", 30),
)
PET_INVENTORY_CAP, PET_START_EQUIP, PET_MAX_EQUIP = 60, 3, 6
PET_EGG_INCUBATOR_SLOTS = 3
PET_EGG_HATCH_MINUTES = (10, 20, 40, 60, 180, 360)
PET_EGG_STOCK_CHANCES = (1.00, 0.60, 0.30, 0.15, 0.075, 0.03)
PET_EQUIP_UPGRADE_PRICES = (19_200, 288_000, 2_880_000)  # D90, 8 starting slots x Common Small income x target time
PET_TRAIT_CHANCE = {"Common": 0.002, "Rare": 0.005, "Legendary": 0.010, "Mythical": 0.020}
WEATHER_LUCK = {"Windborne": 1.5, "Gilded": 2.0, "Stormbark": 4.0, "Crimson": 7.0}  # Crimson ×7 is event-owned Bloodmoon weather, not ordinary weather
SIZES = [("Small", 1.0, 80.0), ("Medium", 1.5, 15.0), ("Large", 2.5, 4.5), ("Gigantic", 5.0, 0.5)]
TOTEM_BONUS = [0.20, 0.30, 0.45, 0.60, 0.80, 1.00]
TOTEM_NAMES = ["Mossroot Idol", "Emberleaf Pillar", "Sunscar Obelisk", "Glimmervault Spire",
               "Moonwhisper Shrine", "Seraph Crown"]
WALK_BASE, WALK_CAP, SP_HALF = 16, 48, 40_000
PACKS_ROBUX = [50, 100, 300, 500, 1000]

# ------------------------------------------------------------------ delegated design/economy values [D43-D58]
# D58 finalizes tree spawn weights, rarity HP/income multipliers and size odds.
# D49 finalizes mutation values; D45/D51/D52 finalize totems, speed and coin packs.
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
# D84/D90: Colossal size is a D77 Branch Luck roll; mutation product uses Secret ordinary
# mutation values plus fixed pet-mutation values, then the full factor caps at x80.
# There is no fixed-Gigantic COLOSSAL_SIZE term.

# weather: chance that each one starts on a 5-minute roll; rarest wins a tie
WEATHER_ROLL_MIN = 5
BLOODMOON_EVENT_STARTS_PER_HOUR = 1  # [Owner D74] scheduled event starts, not a probability
WEATHER = [("Stormbark", 0.06), ("Gilded", 0.12), ("Windborne", 0.25)]  # ordinary weather only; Bloodmoon excluded [D74]
STRIKE_CHANCE = 0.25          # [MG]
STRIKE_AREA_MIN = 5           # [MG]
# six permanent hauling levels: price, speed points per 1 s haul, starting walk speed
SPEED = [(0, 1, 16), (36_000_000, 2, 17), (200_000_000, 5, 18), (900_000_000, 12, 19),
         (4_000_000_000, 30, 20), (18_000_000_000, 80, 21), (90_000_000_000, 240, 22)]  # [D51] unchanged by D80: not tied to tree tiers
TOTEM_PAYBACK_H = [2, 3, 4, 5, 6, 6]
TOTEM_PRICE = [8_600, 192_000, 3_904_000, 66_560_000, 1_024_000_000, 13_107_200_000]  # [D80] ratio-scaled by biome tier
TOTEM_COOLDOWN_H = [2, 3, 4, 6, 8, 12]
TOTEM_MAX_COPIES = 2          # [MG D45] maximum permanent copies per biome totem, per player
TOTEM_TREES = 6               # [MG D45] maximum matching-tier trees per copy; radius remains unverified
OFFLINE_EXT_H = {5: 1, 6: 2}  # [MG] greatest owned extension applies; extensions do not add
PACK_MIN_PER_ROBUX = 600     # [MG D52] minimum coin grant per Robux
PACK_EXAMPLE_INCOME_PER_S = 100_000  # Tier 6 Common Small reference after D80; illustration only
GOAL_DAILY_MIN, GOAL_DAILY_COUNT, GOAL_WEEKLY_MIN = 10, 3, 60
INDEX_MILESTONES = (25, 50, 75, 100)
INDEX_REWARD_MIN = {25: 30, 50: 60, 75: 120, 100: 240}  # [MG D46]
TREE_CONTRIBUTION_SHARE = 0.10  # [MG D43]
THEFT_PAIR_COOLDOWN_S = 30 * 60 # [MG D57]
NOTORIOUS_THEFTS_REQUIRED = 2   # [MG D49/D57]
COLOSSAL_SHARED_MIN, COLOSSAL_BONUS_MIN, COLOSSAL_MIN_SHARE = 10, 20, 0.10
CARRY_SLOW_PER_TIER = 0.04     # [MG D51]

# ------------------------------------------------------------------ formulas
def plot_income(plot, axe, owned, gated=True):
    """Plot tuples are (tree tier, rarity index, size multiplier, mutations). Applies D56 by default."""
    def parts(tr, bonus):
        t, ri, sm, muts = tr
        return base_rate(paying_tier(t, axe) if gated else t) * tree_multiplier(ri, sm, muts, bonus)
    rows = sorted(plot, key=lambda tr: parts(tr, 0.0), reverse=True)
    left = {t: TOTEM_TREES * owned[t] for t in TIERS}   # upper-bound assumption: distinct trees per copy; map overlap not validated
    total = 0.0
    for tr in rows:
        t = tr[0]
        covered = left[t] > 0
        if covered: left[t] -= 1
        total += parts(tr, TOTEM_BONUS[t - 1] if covered else 0.0)
    return total

def chop_allowed(axe_tier, tree_t):
    """D56: an ordinary tree accepts an axe of its tier or one tier below."""
    axe_tier = _tier(axe_tier, "axe tier")
    tree_t = _tier(tree_t, "tree tier")
    return axe_tier >= tree_t - 1

def paying_tier(tree_t, owner_axe):
    """D56: planted trees pay at the lower of specimen tier and highest owned axe tier."""
    tree_t = _tier(tree_t, "tree tier")
    owner_axe = _tier(owner_axe, "highest owned axe tier")
    return min(tree_t, owner_axe)

def _finite_nonnegative(value, label):
    """Reject booleans, non-numbers, NaN, infinity and negative values."""
    if isinstance(value, bool) or not isinstance(value, (int, float)):
        raise ValueError(f"{label} must be a finite non-negative number")
    try:
        finite = math.isfinite(value)
    except OverflowError:
        finite = False
    if not finite or value < 0:
        raise ValueError(f"{label} must be a finite non-negative number")
    return float(value)

def _tier(value, label):
    if isinstance(value, bool) or not isinstance(value, int) or value not in TIERS:
        raise ValueError(f"{label} must be an integer tier from 1 to 6")
    return value

def rarity_chop_extra_seconds(tree_tier, axe_tier, rarity_index):
    """Extra chop time from the finalized D58 rarity HP multiplier."""
    tree_tier = _tier(tree_tier, "tree tier")
    axe_tier = _tier(axe_tier, "axe tier")
    if isinstance(rarity_index, bool) or not isinstance(rarity_index, int) or not 0 <= rarity_index < len(RARITY):
        raise ValueError("rarity index must be an integer from 0 to 5")
    rarity_hp = _finite_nonnegative(RARITY[rarity_index][3], "rarity HP multiplier")
    if rarity_hp <= 0:
        raise ValueError("rarity HP multiplier must be positive")
    effective_hp = tree_hp(tree_tier) * rarity_hp
    extra = max(0.0, (effective_hp - tree_hp(axe_tier)) / axe_damage(axe_tier) * SWING)
    if not math.isfinite(extra):
        raise ValueError("extra chop time must remain finite")
    return extra

def mutation_product(mutations, rarity_i):
    """Distinct ordinary and pet mutation types multiply once; duplicate types count once."""
    if isinstance(rarity_i, bool) or not isinstance(rarity_i, int) or not 0 <= rarity_i < len(RARITY):
        raise ValueError("rarity index must be an integer from 0 to 5")
    if not isinstance(mutations, (tuple, list)):
        raise ValueError("mutations must be a tuple or list of names")
    names = tuple(mutations)
    if any(not isinstance(name, str) or (name not in MUTATION and name not in PET_MUTATION) for name in names):
        raise ValueError("unknown mutation name")
    product = 1.0
    for name in set(names):
        product *= MUTATION[name][rarity_i] if name in MUTATION else PET_MUTATION[name]
    if not math.isfinite(product):
        raise ValueError("mutation product must remain finite")
    return product

def strongest_pet_modifier(values):
    """Pet buffs in the same stat category use the strongest active source, never multiply."""
    if not isinstance(values, (tuple, list)):
        raise ValueError("pet modifiers must be a tuple or list")
    checked = [1.0]
    for value in values:
        value = _finite_nonnegative(value, "pet modifier")
        if value < 1.0:
            raise ValueError("pet modifier must be at least 1")
        checked.append(value)
    return max(checked)

def tree_multiplier(rarity_i, size_m, mutations=(), totem_bonus=0.0, pet_income_multiplier=1.0):
    if isinstance(rarity_i, bool) or not isinstance(rarity_i, int) or not 0 <= rarity_i < len(RARITY):
        raise ValueError("rarity index must be an integer from 0 to 5")
    size_m = _finite_nonnegative(size_m, "size multiplier")
    if size_m <= 0:
        raise ValueError("size multiplier must be positive")
    totem_bonus = _finite_nonnegative(totem_bonus, "totem bonus")
    pet_income_multiplier = _finite_nonnegative(pet_income_multiplier, "pet income multiplier")
    if pet_income_multiplier <= 0:
        raise ValueError("pet income multiplier must be positive")
    combined = RARITY[rarity_i][2] * size_m * mutation_product(mutations, rarity_i)
    combined *= (1 + totem_bonus) * pet_income_multiplier
    if not math.isfinite(combined):
        raise ValueError("combined multiplier must remain finite")
    return min(INCOME_CEILING, combined)

def tree_income(tree_t, owner_axe, rarity_i, size_m, mutations=(), totem_bonus=0.0,
                *, gated=True, pet_income_multiplier=1.0):
    income_tier = paying_tier(tree_t, owner_axe) if gated else _tier(tree_t, "tree tier")
    return base_rate(income_tier) * tree_multiplier(
        rarity_i, size_m, mutations, totem_bonus, pet_income_multiplier
    )

# [D81] Branch Luck curve: a smooth, diminishing climb from x1.10 toward a ceiling of x12.00.
# T = active-equivalent minutes (A + 0.30 x min(O, 480), capped at 540, see Field 05).
BRANCH_LUCK_START = 1.10
BRANCH_LUCK_RANGE = 10.90
BRANCH_LUCK_TIME_CONSTANT_MIN = 150
BRANCH_LUCK_CAP = 12.00

def branch_luck(active_minutes):
    """Branch Luck for active-equivalent minutes T. Raises on non-finite or negative input."""
    if isinstance(active_minutes, bool) or not isinstance(active_minutes, (int, float)) or not math.isfinite(active_minutes) or active_minutes < 0:
        raise ValueError("active_minutes must be a finite non-negative number")
    t = min(active_minutes, 540)
    value = BRANCH_LUCK_START + BRANCH_LUCK_RANGE * (1 - math.exp(-t / BRANCH_LUCK_TIME_CONSTANT_MIN))
    return min(value, BRANCH_LUCK_CAP)

def effective_size_luck(branch_luck_value, weather_luck=1.0, pet_luck=1.0):
    """D90: Branch, weather and pet size-luck compete by maximum; no paid luck source."""
    values = []
    for value, label in ((branch_luck_value, "Branch Luck"),
                         (weather_luck, "weather luck"),
                         (pet_luck, "pet size luck")):
        value = _finite_nonnegative(value, label)
        if value < 1.0:
            raise ValueError(f"{label} must be at least 1")
        values.append(value)
    return max(values)

def bonus_trait_outcomes(rarity, eligible_traits):
    """D90: one compatible bonus trait is chosen uniformly after the rarity's hatch check."""
    if rarity not in ("Common", "Rare", "Legendary", "Mythical", "Secret"):
        raise ValueError("unknown pet rarity")
    if rarity == "Secret":
        return {None: 1.0}
    if not isinstance(eligible_traits, (tuple, list)) or any(
        trait not in ("Quickened", "Focused", "Resonant", "Lasting") for trait in eligible_traits
    ):
        raise ValueError("eligible_traits must contain compatible trait names")
    traits = tuple(dict.fromkeys(eligible_traits))
    if not traits:
        return {None: 1.0}
    chance = PET_TRAIT_CHANCE[rarity]
    result = {None: 1.0 - chance}
    each = chance / len(traits)
    for trait in traits:
        result[trait] = each
    return result

def pet_equip_upgrade_total():
    return sum(PET_EQUIP_UPGRADE_PRICES)

def pet_mutation_check_probability(rarity, interval_minutes):
    """D90: one global pet check; target expected successful applications per 9 eligible online hours."""
    if rarity not in PET_MUTATION_TARGETS:
        raise ValueError("pet mutation rarity must be Rare, Mythical or Secret")
    if isinstance(interval_minutes, bool) or not isinstance(interval_minutes, int) or interval_minutes <= 0 or interval_minutes > 540:
        raise ValueError("pet mutation interval must be a positive whole number of minutes up to 540")
    checks = 540 // interval_minutes
    if checks <= 0:
        raise ValueError("interval must permit at least one check in nine eligible hours")
    return PET_MUTATION_TARGETS[rarity] / checks

def pet_mutation_team_simulation(branch_count=8, runs=20000, hours=9, seed=7, team=PET_MUTATION_TEAM):
    """MOCK D90 model: one global check per pet per interval; distribute proc to least-mutated eligible Branch."""
    if isinstance(branch_count, bool) or not isinstance(branch_count, int) or branch_count < 1 or branch_count > 40:
        raise ValueError("branch_count must be an integer from 1 to 40")
    if isinstance(runs, bool) or not isinstance(runs, int) or runs < 1:
        raise ValueError("runs must be a positive integer")
    hours = _finite_nonnegative(hours, "eligible online hours")
    if hours > 9:
        raise ValueError("simulation window cannot exceed nine eligible online hours")
    rng = random.Random(seed)
    branch_factors, total_apps, mutated_branches = [], 0, 0
    for _ in range(runs):
        applied = [set() for _ in range(branch_count)]
        horizon = int(hours * 60)
        for _, rarity, mutation, interval in team:
            chance = pet_mutation_check_probability(rarity, interval)
            for minute in range(interval, horizon + 1, interval):
                eligible = [i for i, kinds in enumerate(applied) if mutation not in kinds]
                if not eligible:
                    continue
                if rng.random() >= chance:
                    continue
                target = min(eligible, key=lambda i: (len(applied[i]), i))
                applied[target].add(mutation)
                total_apps += 1
        for kinds in applied:
            factor = 1.0
            for name in kinds:
                factor *= PET_MUTATION[name]
            branch_factors.append(factor)
            if kinds:
                mutated_branches += 1
    total_branches = runs * branch_count
    return {
        "branch_count": branch_count, "runs": runs, "hours": hours,
        "expected_applications_per_run": total_apps / runs,
        "share_branches_mutated": mutated_branches / total_branches,
        "mean_pet_mutation_factor_per_branch": sum(branch_factors) / total_branches,
        "mean_total_branch_factor_sum": sum(branch_factors) / runs,
    }

def kinds_pet(kinds, factors):
    return tuple(name for name in kinds if name in factors)

def branch_wait_value(horizon_minutes, wait_minutes):
    """Single-Branch illustration: future income time multiplied by expected size factor."""
    horizon_minutes = _finite_nonnegative(horizon_minutes, "income horizon")
    wait_minutes = _finite_nonnegative(wait_minutes, "wait time")
    if wait_minutes > horizon_minutes:
        return 0.0
    return (horizon_minutes - wait_minutes) * size_factor(branch_luck(min(540.0, wait_minutes)))

def best_branch_wait_minutes(horizon_minutes):
    """Illustrative discrete search; excludes concurrent activities and income beyond the horizon."""
    horizon_minutes = _finite_nonnegative(horizon_minutes, "income horizon")
    limit = int(min(540, horizon_minutes))
    values = [(branch_wait_value(horizon_minutes, minute), minute) for minute in range(limit + 1)]
    best_value = max(row[0] for row in values)
    return min(minute for value, minute in values if abs(value - best_value) < 1e-9)

def colossal_mutation_product(mutations):
    """D84/D90: ordinary mutations use their Secret column; pet mutations use fixed factors."""
    return mutation_product(mutations, 5)

def colossal_factor(home_tier, size_luck, mutations=(), pet_income_multiplier=1.0):
    """Total Colossal modifier before the home-biome Common Small base rate; capped at x80."""
    home_tier = _tier(home_tier, "Colossal home tier")
    size_luck = _finite_nonnegative(size_luck, "Colossal Branch Luck")
    if size_luck < 1.0:
        raise ValueError("Colossal Branch Luck must be at least 1")
    pet_income_multiplier = _finite_nonnegative(pet_income_multiplier, "Colossal pet income multiplier")
    if pet_income_multiplier <= 0:
        raise ValueError("Colossal pet income multiplier must be positive")
    value = (COLOSSAL_BASE_MULTIPLIERS[home_tier - 1] * CELESTIAL_MULT
             * size_factor(size_luck) * colossal_mutation_product(mutations)
             * pet_income_multiplier)
    if not math.isfinite(value):
        raise ValueError("Colossal modifier must remain finite")
    return min(COLOSSAL_INCOME_CEILING, value)

def colossal_income_per_second(home_tier, size_luck, mutations=(), pet_income_multiplier=1.0):
    home_tier = _tier(home_tier, "Colossal home tier")
    return base_rate(home_tier) * colossal_factor(home_tier, size_luck, mutations, pet_income_multiplier)

def size_odds(luck=1.0):
    luck = _finite_nonnegative(luck, "size luck")
    if luck < 1.0:
        raise ValueError("size luck must be at least 1")
    w = [p * (1 if i == 0 else luck) for i, (_, _, p) in enumerate(SIZES)]
    total = sum(w)
    if not math.isfinite(total) or total <= 0:
        raise ValueError("size weights must have a finite positive total")
    return [x / total for x in w]

def size_factor(luck=1.0):
    """Expected size income factor for effective size luck (sum of probability x size multiplier)."""
    return sum(prob * size[1] for prob, size in zip(size_odds(luck), SIZES))

def walk_speed(level, sp):
    if isinstance(level, bool) or not isinstance(level, int) or not 0 <= level < len(SPEED):
        raise ValueError("speed level must be an integer from 0 to 6")
    sp = _finite_nonnegative(sp, "speed points")
    base = SPEED[level][2]
    # Divide first: multiplying a huge but finite `sp` by the speed range can overflow.
    fraction = sp / (sp + SP_HALF)
    speed = base + (WALK_CAP - base) * fraction
    # Preserve the model's strict-below-cap invariant despite float rounding at extreme inputs.
    strict_cap = WALK_CAP - WALK_CAP * sys.float_info.epsilon
    return min(speed, strict_cap)

def carry_speed(level, sp, stump_tier):
    _tier(stump_tier, "stump tier")
    return walk_speed(level, sp) * (1 - CARRY_SLOW_PER_TIER * stump_tier)

def haul_points(level, paid_mult=1, pet_mult=1.0):
    if isinstance(level, bool) or not isinstance(level, int) or not 0 <= level < len(SPEED):
        raise ValueError("speed level must be an integer from 0 to 6")
    paid_mult = _finite_nonnegative(paid_mult, "paid speed multiplier")
    pet_mult = _finite_nonnegative(pet_mult, "pet speed multiplier")
    if paid_mult not in (1, 2, 4, 6, 8):
        raise ValueError("paid speed multiplier must be 1, 2, 4, 6 or 8")
    if pet_mult < 1:
        raise ValueError("pet speed multiplier must be at least 1")
    # D90: paid Speed and pet Speed are competing sources; strongest wins, they do not multiply.
    points = SPEED[level][1] * max(paid_mult, pet_mult)
    if not math.isfinite(points):
        raise ValueError("haul points must remain finite")
    return points

def pack_coins(income_per_s, hours):
    income_per_s = _finite_nonnegative(income_per_s, "passive income")
    hours = _finite_nonnegative(hours, "pack income hours")
    grant = income_per_s * hours * 3600
    if not math.isfinite(grant):
        raise ValueError("coin-pack grant must remain finite")
    return math.floor(grant)

def pack_fits(balance, grant):
    """True when a whole grant fits immediately; paid overflow is queued separately."""
    balance = _finite_nonnegative(balance, "coin balance")
    grant = _finite_nonnegative(grant, "coin grant")
    if balance > COIN_CAP:
        raise ValueError("coin balance is above the approved cap")
    return balance + grant <= COIN_CAP

def coin_pack_grant(income_per_s, pack_robux):
    """D52: 300 Robux = 9 hours, using the server receipt-time income snapshot."""
    income_per_s = _finite_nonnegative(income_per_s, "passive income")
    if isinstance(pack_robux, bool) or not isinstance(pack_robux, int) or pack_robux not in PACKS_ROBUX:
        raise ValueError("pack price must be one of the approved Robux price points")
    income_grant = math.floor(income_per_s * 32_400 * pack_robux / 300)
    return max(PACK_MIN_PER_ROBUX * pack_robux, income_grant)

def split_paid_grant(balance, grant):
    """Return (coins to credit now, paid remainder to persist by PurchaseId)."""
    for value, label in ((balance, "coin balance"), (grant, "paid coin grant")):
        if isinstance(value, bool) or not isinstance(value, int) or value < 0:
            raise ValueError(f"{label} must be a non-negative whole-coin integer")
    if balance > COIN_CAP:
        raise ValueError("coin balance is above the approved cap")
    immediate = min(grant, COIN_CAP - balance)
    return immediate, grant - immediate

def offline_coins(income_per_s, seconds_away, cap_h=OFFLINE_BASE_H):
    income_per_s = _finite_nonnegative(income_per_s, "offline income")
    if isinstance(seconds_away, bool) or not isinstance(seconds_away, (int, float)):
        raise ValueError("time away must be finite")
    try:
        finite_time = math.isfinite(seconds_away)
    except OverflowError:
        finite_time = False
    if not finite_time:
        raise ValueError("time away must be finite")
    seconds_away = max(0.0, float(seconds_away))
    cap_h = _finite_nonnegative(cap_h, "offline cap hours")
    credit = income_per_s * min(seconds_away, cap_h * 3600)
    if not math.isfinite(credit):
        raise ValueError("offline credit must remain finite")
    return math.floor(credit)

def add_coins(balance, amount):
    balance = _finite_nonnegative(balance, "coin balance")
    amount = _finite_nonnegative(amount, "coin amount")
    if balance > COIN_CAP:
        raise ValueError("coin balance is above the approved cap")
    total = balance + amount
    if not math.isfinite(total):
        return COIN_CAP
    return min(COIN_CAP, total)

def tree_contribution_threshold(maximum_hp):
    """D43: 10% of maximum tree HP, rounded upward to a whole damage point."""
    maximum_hp = _finite_nonnegative(maximum_hp, "maximum tree HP")
    if maximum_hp <= 0:
        raise ValueError("maximum tree HP must be positive")
    return math.ceil(maximum_hp * TREE_CONTRIBUTION_SHARE)

def stump_contributor_eligible(applied_damage, maximum_hp):
    """Only server-applied damage counts toward D43 eligibility."""
    applied_damage = _finite_nonnegative(applied_damage, "server-applied damage")
    return applied_damage >= tree_contribution_threshold(maximum_hp)

def stump_award_winner(contributors, maximum_hp):
    """Pick highest-damage connected qualifier; ties use first threshold-crossing sequence.

    Each record: (user_id, server_applied_damage, first_threshold_sequence, connected).
    """
    threshold = tree_contribution_threshold(maximum_hp)
    eligible = []
    for user_id, damage, sequence, connected in contributors:
        damage = _finite_nonnegative(damage, "server-applied damage")
        if isinstance(sequence, bool) or not isinstance(sequence, int) or sequence < 0:
            raise ValueError("first threshold sequence must be a non-negative integer")
        if not isinstance(connected, bool):
            raise ValueError("connected must be a boolean")
        if connected and damage >= threshold:
            eligible.append((user_id, damage, sequence))
    if not eligible:
        return None
    highest = max(row[1] for row in eligible)
    tied = [row for row in eligible if row[1] == highest]
    return min(tied, key=lambda row: row[2])[0]

def index_reward_coins(milestone, income_per_s, axe_tier):
    """D46: one reward for each combined Tree Index milestone."""
    if isinstance(milestone, bool) or not isinstance(milestone, int) or milestone not in INDEX_REWARD_MIN:
        raise ValueError("Index milestone must be 25, 50, 75 or 100")
    return reward_coins(INDEX_REWARD_MIN[milestone], income_per_s, axe_tier)

def theft_pair_credit_allowed(last_counted_at, now):
    """D57: pair-based progression credit cooldown; this never blocks physical theft."""
    now = _finite_nonnegative(now, "current timestamp")
    if last_counted_at is None:
        return True
    last_counted_at = _finite_nonnegative(last_counted_at, "last counted theft timestamp")
    return now - last_counted_at >= THEFT_PAIR_COOLDOWN_S

def notorious_eligible(completed_qualifying_thefts):
    """D49/D57: two successfully completed thefts of the same specimen are required."""
    if isinstance(completed_qualifying_thefts, bool) or not isinstance(completed_qualifying_thefts, int) or completed_qualifying_thefts < 0:
        raise ValueError("completed theft count must be a non-negative integer")
    return completed_qualifying_thefts >= NOTORIOUS_THEFTS_REQUIRED

def reward_coins(minutes, income_per_s, axe_tier):
    minutes = _finite_nonnegative(minutes, "reward minutes")
    income_per_s = _finite_nonnegative(income_per_s, "passive income")
    _tier(axe_tier, "axe tier")
    reward = minutes * 60 * max(income_per_s, base_rate(axe_tier))
    if not math.isfinite(reward):
        raise ValueError("reward must remain finite")
    return math.floor(reward)

def colossal_coins(income_per_s, axe_tier, my_damage, top_damage, event_hp):
    income_per_s = _finite_nonnegative(income_per_s, "passive income")
    my_damage = _finite_nonnegative(my_damage, "player damage")
    top_damage = _finite_nonnegative(top_damage, "top damage")
    event_hp = _finite_nonnegative(event_hp, "event HP")
    _tier(axe_tier, "axe tier")
    if event_hp <= 0 or top_damage <= 0 or my_damage <= 0 or my_damage / event_hp < COLOSSAL_MIN_SHARE:
        return 0
    bonus = COLOSSAL_BONUS_MIN * min(1.0, my_damage / top_damage)
    return reward_coins(COLOSSAL_SHARED_MIN + bonus, income_per_s, axe_tier)

def format_short(n):
    for v, s in ((1e15, "Qa"), (1e12, "T"), (1e9, "B"), (1e6, "M"), (1e3, "K")):
        if n >= v: return f"{n / v:.3g}{s}"
    return f"{n:.3g}"

def sensitivity_values():
    """Deterministic sensitivity examples using finalized rules and labeled model assumptions."""
    rarity_avg = sum(row[1] / 100 * row[2] for row in RARITY)
    size_avg = sum(probability * size[1]
                   for probability, size in zip(size_odds(), SIZES))
    combined_avg = rarity_avg * size_avg

    mid_tree = base_rate(3) * combined_avg
    late_tree = base_rate(6) * combined_avg
    mid_six = 6 * mid_tree
    mid_seven = 7 * mid_tree
    late_36 = 36 * late_tree
    late_40 = 40 * late_tree

    # One Windborne mutation on one otherwise average Tier 6 specimen.
    windborne_avg = sum(
        row[1] / 100 * row[2] * MUTATION["Windborne"][i]
        for i, row in enumerate(RARITY)
    ) * size_avg
    late_40_one_mutation = late_40 + base_rate(6) * (windborne_avg - combined_avg)

    # One top-tier totem affects one Tier 6 tree only in this illustration.
    # D45 ownership/copy caps are final; this assumes distinct coverage up to six matching trees per copy.
    top_totem_avg = sum(
        row[1] / 100 * size_avg
        * tree_multiplier(i, 1.0, (), TOTEM_BONUS[-1])
        for i, row in enumerate(RARITY)
    )
    late_40_one_totem = late_40 + base_rate(6) * (top_totem_avg - combined_avg)

    high_balance_start = COIN_CAP - 1_000_000_000_000
    high_balance_requested = 1_000_000_000 * 3600
    high_balance_end = add_coins(high_balance_start, high_balance_requested)

    return {
        "rarity_average": rarity_avg,
        "size_average": size_avg,
        "combined_average": combined_avg,
        "new_player_eight_t1_trees": PLOT_START * base_rate(1),
        "midgame_six_t3_trees": mid_six,
        "midgame_seven_t3_trees": mid_seven,
        "late_36_t6_trees": late_36,
        "late_40_t6_trees": late_40,
        "late_40_one_extra_windborne": late_40_one_mutation,
        "late_40_one_top_totem": late_40_one_totem,
        "offline_8h_per_coin_s": offline_coins(1, 10 * 3600, 8),
        "offline_10h_per_coin_s": offline_coins(1, 10 * 3600, 10),
        "near_cap_start": high_balance_start,
        "near_cap_requested": high_balance_requested,
        "near_cap_end": high_balance_end,
        "speed_levels": tuple((i, row[0], row[1]) for i, row in enumerate(SPEED)),
        "midgame_tree_income": mid_tree,
        "late_tree_income": late_tree,
    }

def sensitivity_tables():
    values = sensitivity_values()
    print("\n## Deterministic sensitivity examples (MODEL OUTPUT, not playtest data)\n")
    print(
        "Assumptions: D58 rarity weights/income/HP and size odds are finalized. "
        "Mid-game = six Tier 3 trees; late-game = Tier 6 trees in a 40-slot plot. "
        "Mutation/totem sensitivity rows modify one specimen only; actual totem coverage is unverified."
    )
    print("\n| Scenario | Income / result |")
    print("|---|---:|")
    print(f"| New player: 8 Tier 1 Common Small trees | {format_short(values['new_player_eight_t1_trees'])} coins/s |")
    print(f"| Expected rarity multiplier | x{values['rarity_average']:.3f} |")
    print(f"| Expected size-distribution multiplier | x{values['size_average']:.4f} |")
    print("| Expected rarity x size multiplier | x{:.4f} |".format(values["combined_average"]))
    print(f"| Mid-game: 6 Tier 3 expected trees | {format_short(values['midgame_six_t3_trees'])} coins/s |")
    print(f"| Add one Tier 3 tree (6 → 7) | {format_short(values['midgame_seven_t3_trees'])} coins/s ({(values['midgame_seven_t3_trees'] / values['midgame_six_t3_trees'] - 1) * 100:.1f}% more) |")
    print(f"| Late-game: 36 Tier 6 expected trees | {format_short(values['late_36_t6_trees'])} coins/s |")
    print(f"| Near-full plot: 40 Tier 6 expected trees | {format_short(values['late_40_t6_trees'])} coins/s ({(values['late_40_t6_trees'] / values['late_36_t6_trees'] - 1) * 100:.1f}% more than 36) |")
    print(f"| One Windborne mutation added to one Tier 6 specimen | {format_short(values['late_40_one_extra_windborne'])} coins/s |")
    print(f"| One top-tier totem applied to one Tier 6 specimen | {format_short(values['late_40_one_top_totem'])} coins/s |")
    print(f"| Offline return: 8-hour base, per 1 coin/s | {format_short(values['offline_8h_per_coin_s'])} coins |")
    print(f"| Offline return: 10-hour extended cap, per 1 coin/s | {format_short(values['offline_10h_per_coin_s'])} coins |")
    print(f"| Near-cap balance start | {format_short(values['near_cap_start'])} coins |")
    print(f"| 1-hour accrual requested at 1B coins/s | {format_short(values['near_cap_requested'])} coins |")
    print(f"| Balance after cap safety | {format_short(values['near_cap_end'])} coins (cap {format_short(COIN_CAP)}) |")
    print("\n| Speed level | Upgrade price | Speed Points per 1-second haul |")
    print("|---:|---:|---:|")
    for level, price, output in values["speed_levels"]:
        print(f"| {level} | {format_short(price) if price else 'Free'} | {output} |")
    print("\nD58 rarity HP chop-time example: Tier 3 tree, Tier 3 axe.")
    print("| Rarity | HP multiplier | Extra chop seconds vs Common |")
    print("|---|---:|---:|")
    for i, row in enumerate(RARITY):
        print(f"| {row[0]} | x{row[3]:.2f} | {rarity_chop_extra_seconds(3, 3, i):.2f} |")

# ------------------------------------------------------------------ integrity checks
CHECKS = []
def check(name, ok):
    CHECKS.append((name, bool(ok)))

def rejects(function, *args, **kwargs):
    try:
        function(*args, **kwargs)
    except (TypeError, ValueError, IndexError, KeyError):
        return True
    return False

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
    check("x40 cap applies after the totem modifier",
          tree_multiplier(5, 5.0, (), 0.0) == 25.0 and tree_multiplier(5, 5.0, (), 1.0) == 40.0)
    check("D49 duplicate mutation type counts once",
          tree_multiplier(0, 1.0, ("Gilded", "Gilded")) == tree_multiplier(0, 1.0, ("Gilded",)))
    check("explicit ungated comparison uses actual tree biome tier",
          plot_income([(3, 0, 1.0, ())], 1, [0] * 7, gated=False) == base_rate(3))
    check("D58 rarity HP increases chop time before specimen delivery",
          rarity_chop_extra_seconds(3, 3, 5) > rarity_chop_extra_seconds(3, 3, 0))
    check("Index milestone thresholds and reward minutes are finalized",
          INDEX_MILESTONES == (25, 50, 75, 100) and INDEX_REWARD_MIN == {25: 30, 50: 60, 75: 120, 100: 240})
    sensitivity = sensitivity_values()
    check("D69 plot capacity is 8 starting, eight +4 upgrades, maximum 40",
          PLOT_START == 8 and PLOT_STEP == 4 and EXPANSIONS == 8
          and PLOT_START + PLOT_STEP * EXPANSIONS == 40)
    check("D70 expansion prices match the progression-derived formula",
          derive_expansion_prices() == EXPANSION_PRICES and len(EXPANSION_PRICES) == EXPANSIONS)
    check("D70 prices are non-decreasing, whole coins and below the balance cap",
          all(isinstance(price, int) and price > 0 for price in EXPANSION_PRICES)
          and all(b >= a for a, b in zip(EXPANSION_PRICES, EXPANSION_PRICES[1:]))
          and sum(EXPANSION_PRICES) < COIN_CAP)
    check("D70 first two expansions stay below one quarter of the next axe price",
          all(EXPANSION_PRICES[i] <= 0.25 * AXE_PRICE[2] for i in (0, 1)))
    check("D70 every individual expansion price stays below the 5Qa price ceiling",
          max(EXPANSION_PRICES) <= PRICE_CAP)
    check("deterministic sensitivity includes additional tree and near-full plot",
          sensitivity["midgame_seven_t3_trees"] > sensitivity["midgame_six_t3_trees"]
          and sensitivity["late_40_t6_trees"] > sensitivity["late_36_t6_trees"])
    check("deterministic sensitivity includes cap and 10-hour offline boundary",
          sensitivity["near_cap_end"] == COIN_CAP
          and sensitivity["offline_10h_per_coin_s"] > sensitivity["offline_8h_per_coin_s"])
    check("coin grant exact fit is identified correctly", pack_fits(COIN_CAP - 100, 100))
    check("coin grant overflow is queued rather than discarded", split_paid_grant(COIN_CAP - 100, 101) == (100, 1))
    check("zero top damage cannot divide by zero", colossal_coins(100, 3, 5, 0, 100) == 0)
    check("negative coin amount is rejected", rejects(add_coins, 100, -1))
    check("NaN coin amount is rejected", rejects(add_coins, 100, math.nan))
    check("infinite offline income is rejected", rejects(offline_coins, math.inf, 3600))
    check("negative time away pays zero", offline_coins(100, -5) == 0)
    check("D84 Tree of Life expected Colossal factor uses the D77 size roll", abs(colossal_factor(6, branch_luck(0)) - 12.487) < 0.002)
    check("D84 Tree of Life reaches its nine-hour expected factor", abs(colossal_factor(6, branch_luck(540)) - 17.059) < 0.002)
    check("Colossal mutation product uses Secret-column values and pet mutation factors",
          abs(colossal_factor(1, 11.70, ("Stormbark", "Breathfire"))
              - min(80.0, 3.00 * CELESTIAL_MULT * size_factor(11.70) * 4.00 * 1.35)) < 1e-9)
    check("Colossal income is based on home-biome Common Small rate", colossal_income_per_second(6, 11.70) > colossal_income_per_second(5, 11.70))
    check("mutation multipliers stack multiplicatively",
          tree_multiplier(0, 1.0, ("Windborne", "Gilded")) == 3.0)
    check("Bloodmoon is excluded from ordinary weather", all(name != "Crimson" for name, _ in WEATHER))
    check("Bloodmoon event start cadence is once per hour", BLOODMOON_EVENT_STARTS_PER_HOUR == 1)
    check("Bloodmoon event keeps the ×7 size-luck reference", WEATHER_LUCK["Crimson"] == 7.0)
    prices = [p for p, _, _ in SPEED]
    check("speed upgrade prices rise", all(b > a for a, b in zip(prices[1:], prices[2:])))
    check("speed output rises", all(b[1] > a[1] for a, b in zip(SPEED, SPEED[1:])))
    check("level 6 output is 240 Speed Points per completed haul", SPEED[6][1] == 240)
    check("six-level upgrade total is exactly 113.136B", sum(prices) == 113_136_000_000)
    check("walk speed never reaches 48", all(walk_speed(l, sp) < 48 for l in range(7) for sp in (0, 1e3, 1e6, 1e12)))
    check("walk speed rises with level at any speed points",
          all(walk_speed(l + 1, sp) > walk_speed(l, sp) for l in range(6) for sp in (0, 5e4, 1e7)))
    check("approved non-expansion prices are at or under 5Qa", max(prices + TOTEM_PRICE + AXE_PRICE + AXE_PRICE_OPTION_B) <= PRICE_CAP)
    check("totem prices rise", all(b > a for a, b in zip(TOTEM_PRICE, TOTEM_PRICE[1:])))
    check("totem cooldown starts at 2h and rises", TOTEM_COOLDOWN_H[0] == 2 and all(b > a for a, b in zip(TOTEM_COOLDOWN_H, TOTEM_COOLDOWN_H[1:])))
    for i in range(6):
        exact = TOTEM_PAYBACK_H[i] * 3600 * TOTEM_TREES * base_rate(i + 1) * TOTEM_BONUS[i]
        check(f"totem {i+1} price within 3% of its payback formula", abs(TOTEM_PRICE[i] / exact - 1) < 0.03)
    check("balance never passes the cap", add_coins(COIN_CAP - 1, 10 ** 20) == COIN_CAP)
    check("offline pay stops at the approved base cap", offline_coins(10, 10 ** 9) == 10 * 8 * 3600)
    check("offline pay supports the approved maximum 10-hour extension", offline_coins(10, 10 ** 9, 10) == 10 * 10 * 3600)
    check("Colossal eligibility uses the finalized 10% threshold",
          colossal_coins(100, 3, 9, 50, 100) == 0 and colossal_coins(100, 3, 10, 50, 100) > 0)
    check("paid Speed multiplies points per haul only", haul_points(3, 8) == 96 and haul_points(3, 1) == 12)
    check("pet and paid Speed use strongest source only", haul_points(3, 2, 2.6) == haul_points(3, 1, 2.6))
    check("unsupported paid Speed multipliers are rejected", rejects(haul_points, 3, 3))
    check("D90 size-luck sources use max only", effective_size_luck(4.69, 7.0, 3.14) == 7.0)
    check("D90 pet mutation proc rate matches nine-hour target", abs(pet_mutation_check_probability("Rare", 15) * 36 - 0.35) < 1e-12)
    check("D90 best six-pet mutation loadout includes four Secret and two Mythical pets",
          len(PET_MUTATION_TEAM) == PET_MAX_EQUIP
          and sum(1 for _, rarity, _, _ in PET_MUTATION_TEAM if rarity == "Secret") == 4
          and sum(1 for _, rarity, _, _ in PET_MUTATION_TEAM if rarity == "Mythical") == 2)
    check("D90 six-pet mutation loadout expected nine-hour applications total 2.84",
          abs(sum(PET_MUTATION_TARGETS[rarity] for _, rarity, _, _ in PET_MUTATION_TEAM) - 2.84) < 1e-12)
    check("D90 pet equip upgrade total is D80-recalculated", sum(PET_EQUIP_UPGRADE_PRICES) == 3_187_200)
    check("D90 pet capacity and incubator limits are bounded", PET_MAX_EQUIP == 6 and PET_INVENTORY_CAP == 60 and PET_EGG_INCUBATOR_SLOTS == 3)
    check("D52 300 Robux equals 9 income-hours at the D80 Tier 6 Common Small example", coin_pack_grant(100_000, 300) == 3_240_000_000)
    check("D52 payout minimum is 600 coins per Robux", coin_pack_grant(0, 100) == 60_000)
    check("D52 pack payouts use the D80 100,000 coins/s illustration", [coin_pack_grant(100_000, r) for r in PACKS_ROBUX] == [540_000_000, 1_080_000_000, 3_240_000_000, 5_400_000_000, 10_800_000_000])
    check("D43 contributor threshold rounds upward", tree_contribution_threshold(101) == 11)
    check("D43 connected highest-damage contributor wins, then earliest threshold sequence", stump_award_winner([("A", 60, 2, True), ("B", 60, 1, True), ("C", 100, 0, False)], 100) == "B")
    check("D46 Index milestone helper uses 30/60/120/240 reward minutes", index_reward_coins(25, 0, 3) == reward_coins(30, 0, 3))
    check("D48 Colossal reaches 30 minutes at maximum relative contribution", colossal_coins(100, 3, 50, 50, 100) == reward_coins(30, 100, 3))
    check("D56 income gate is the default for tree income", tree_income(3, 1, 0, 1.0) == base_rate(1))
    check("D56 ordinary chop eligibility allows only same-tier or one-below", chop_allowed(1, 2) and not chop_allowed(1, 3))

# ------------------------------------------------------------------ simulation [ASM]
PROFILES = {   # efficiency, stumps lost, minutes day 1, minutes later, play every N days  [MG 5.11]
    "Slow":    (0.50, 0.25, 25, 20, 2),
    "Average": (0.70, 0.15, 45, 30, 1),
    "Active":  (0.90, 0.10, 90, 60, 1),
}
LOOP_S = [26, 36, 46, 56, 67, 77]          # seconds per tree before efficiency [MG range]
HAUL_SHARE = 0.10                          # share of play time spent hauling [ASM]
FARM_CHOP_LIMIT_S = 90.0                   # [ASM] optional farm-choice strategy: highest eligible biome with Common Small chop <= 90 s

def simulate(profile, seed, *, full=True, rule="gated", farm_policy="axe_tier", days=60,
             totems=False, weather=True, rarity=True, size=True, goals=True, lost=None,
             track_expansion_completion=False):
    if profile not in PROFILES:
        raise ValueError(f"unknown simulation profile: {profile}")
    if rule not in ("gated", "gates", "ungated", "none", "axe_income_gate"):
        raise ValueError(f"unknown progression rule: {rule}")
    # D56 is the default production design. Ungated variants remain comparison baselines only.
    gate_chop = rule in ("gated", "gates")
    gate_income = rule in ("gated", "gates", "axe_income_gate")
    if farm_policy not in ("axe_tier", "one_biome_ahead", "highest_under_chop_limit"):
        raise ValueError(f"unknown farm policy: {farm_policy}")
    if not isinstance(goals, bool):
        raise ValueError("goals must be a boolean")
    if not isinstance(track_expansion_completion, bool):
        raise ValueError("track_expansion_completion must be a boolean")
    eff, lost_p, first, later, every = PROFILES[profile]
    if lost is not None: lost_p = lost
    rng = random.Random(seed)
    coins, axe, level, exp, sp, now = 0.0, 1, 0, 0, 0.0, 0.0
    plot, owned, ready_at, got, got_exp = [], [0] * 7, {}, {}, {}
    struck, weather_clock, last_end = None, 0.0, None

    def tree_value(tr, axe_now):
        t, ri, sm, muts = tr
        income_tier = paying_tier(t, axe_now) if gate_income else t
        return base_rate(income_tier) * tree_multiplier(ri, sm, muts)

    def income():
        return plot_income(plot, axe, owned, gated=gate_income)

    day = 0
    while day < days and (6 not in got or (track_expansion_completion and exp < EXPANSIONS)):
        day += 1
        if every > 1 and (day - 1) % every: continue
        if last_end is not None:
            ext = max([OFFLINE_EXT_H.get(t, 0) for t in TIERS if owned[t]] or [0])
            coins = add_coins(coins, offline_coins(income(), (day - 1) * 86400 - last_end, OFFLINE_BASE_H + ext))
        # [ASM] When enabled, the model assumes all available daily/weekly goals are claimed.
        # This is not a measured player completion rate; compare with goals=False.
        if full and goals:
            coins = add_coins(coins, reward_coins(GOAL_DAILY_MIN * GOAL_DAILY_COUNT, income(), axe) if income() else 0)
            if day % 7 == 0 and income(): coins = add_coins(coins, reward_coins(GOAL_WEEKLY_MIN, income(), axe))
        length = (first if day == 1 else later) * 60
        t_in = 0.0
        while t_in < length and (6 not in got or (track_expansion_completion and exp < EXPANSIONS)):
            # which biome to farm
            # Farm choice is a player-strategy assumption, separate from eligibility/payment rules.
            if farm_policy == "axe_tier":
                farm = axe
            elif farm_policy == "one_biome_ahead":
                farm = min(6, axe + 1)  # candidate strategy only
            else:
                # Strategy assumption: highest biome whose Common Small chop estimate is <= 90 s.
                # D56's axe-tier rule is still enforced for the normal gated simulation.
                eligible_biomes = [
                    t for t in TIERS
                    if (not gate_chop or chop_allowed(axe, t))
                    and tree_hp(t) / axe_damage(axe) * SWING <= FARM_CHOP_LIMIT_S
                ]
                farm = max(eligible_biomes) if eligible_biomes else axe

            # D58 rarity and HP are known when the specimen spawns, before its chop-time calculation.
            ri = rng.choices(range(6), [r[1] for r in RARITY])[0] if full and rarity else 0
            extra_chop = rarity_chop_extra_seconds(farm, axe, ri)
            dt = LOOP_S[farm - 1] / eff + extra_chop
            t_in += dt; now += dt; weather_clock += dt
            coins = add_coins(coins, income() * dt)
            sp += haul_points(level) * dt * HAUL_SHARE
            # Colossal event scheduling is excluded from this baseline loop; D48 reward amounts
            # are calculated by the dedicated helper but not sampled without an event schedule.
            while weather_clock >= WEATHER_ROLL_MIN * 60:
                weather_clock -= WEATHER_ROLL_MIN * 60
                if full and weather:
                    for name, p in WEATHER:
                        if rng.random() < p:
                            if rng.random() < STRIKE_CHANCE: struck = (name, now + STRIKE_AREA_MIN * 60)
                            break
            if rng.random() >= lost_p:
                sm, muts = 1.0, ()
                luck = 1.0
                if full:
                    m = []
                    if struck and now <= struck[1]:
                        m.append(struck[0]); luck = WEATHER_LUCK[struck[0]]; struck = None
                    # D57 theft-pair and same-specimen provenance are not sampled in this no-theft baseline.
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
            # [ASM] Model strategy buys the next stronger axe when affordable. D50 allows skipping axes;
            # this loop represents one modeled spend strategy, not a purchase/unlock restriction.
            # buying: axe first; other things only if at most 25% of the next axe price
            while axe < 6 and coins >= AXE_PRICE[axe]:
                coins -= AXE_PRICE[axe]; axe += 1
                got[axe] = (day, round(now / 60))
            limit = 0.25 * AXE_PRICE[axe] if axe < 6 else math.inf
            # This next-axe ceiling is a model spending policy, not a game purchase prerequisite.
            while (
                exp < EXPANSIONS
                and len(plot) >= PLOT_START + PLOT_STEP * exp
                and expansion_price(exp) is not None
                and expansion_price(exp) <= limit
                and coins >= expansion_price(exp)
            ):
                coins -= expansion_price(exp)
                exp += 1
                got_exp[exp] = (day, round(now / 60))
            if axe < 6:
                while level < 6 and SPEED[level + 1][0] <= limit and coins >= SPEED[level + 1][0]:
                    coins -= SPEED[level + 1][0]; level += 1
                if full and totems:
                    for t in range(1, axe + 1):
                        if owned[t] < TOTEM_MAX_COPIES and TOTEM_PRICE[t - 1] <= limit and coins >= TOTEM_PRICE[t - 1] \
                                and (day - 1) * 86400 + t_in >= ready_at.get(t, 0) and sum(1 for tr in plot if tr[0] == t) > owned[t] * TOTEM_TREES:
                            coins -= TOTEM_PRICE[t - 1]; owned[t] += 1; ready_at[t] = (day - 1) * 86400 + t_in + TOTEM_COOLDOWN_H[t - 1] * 3600
        last_end = (day - 1) * 86400 + t_in
    return {"got": got, "got_exp": got_exp, "income": income(), "walk": walk_speed(level, sp), "level": level,
            "plot": len(plot), "expansions": exp, "totems": sum(owned), "days": day}

def summary(profile, runs=200, **kw):
    out = {}
    res = [simulate(profile, 1000 + i, **kw) for i in range(runs)]
    for axe in (2, 3, 4, 5, 6):
        d = sorted(r["got"].get(axe, (999, 0))[0] for r in res)
        out[axe] = (d[len(d) // 10], int(statistics.median(d)), d[(9 * len(d)) // 10])
    return out

def fmt(c, day_limit=60):
    def show_day(day):
        return f">{day_limit}" if day >= 999 else str(day)

    return " | ".join(
        f"{show_day(m)} ({show_day(lo)}–{show_day(hi)})"
        for lo, m, hi in (c[a] for a in (2, 3, 4, 5, 6))
    )


def expansion_summary(profile, runs=50):
    """Conservative Common Small expansion timing; model output, not observed player timing."""
    results = [
        simulate(profile, 1000 + i, full=False, rule="gated", farm_policy="axe_tier",
                 totems=False, weather=False, goals=False, track_expansion_completion=True)
        for i in range(runs)
    ]
    out = {}
    for upgrade in range(1, EXPANSIONS + 1):
        days = sorted(row["got_exp"].get(upgrade, (999, 0))[0] for row in results)
        out[upgrade] = (days[len(days) // 10], int(statistics.median(days)), days[(9 * len(days)) // 10])
    return out

def report(runs=200):
    print("## Axe progression: median (10th-90th percentile) day reached")
    print("Primary scenarios use finalized D56 chopping and planted-tree income rules.")
    print("All results are deterministic model outputs, not Studio or LIVE player evidence.")
    print("D46 Index reward timing, D48 Colossal event scheduling and D57 theft-derived Notorious are not sampled by this baseline.")
    print("| Scenario | Stone | Arcane | Obsidian | Supreme | Amber |")
    print("|---|---|---|---|---|---|")
    def row(label, profile, **kw):
        print(f"| {label} | {fmt(summary(profile, runs, **kw))} |", flush=True)
    for profile in PROFILES:
        row(f"{profile}, D56 gated Common Small reference", profile, full=False, rule="gated", farm_policy="axe_tier")
    for profile in PROFILES:
        row(f"{profile}, D56 gated full model; goals claimed [ASM]", profile, rule="gated", farm_policy="axe_tier", goals=True)
    for profile in PROFILES:
        row(f"{profile}, D56 gated highest biome under 90-second Common chop [ASM]", profile, rule="gated", farm_policy="highest_under_chop_limit")
    row("Average, D56 gated without daily/weekly goal rewards", "Average", rule="gated", farm_policy="axe_tier", goals=False)
    print("\n## Plot expansion progression — Common Small baseline")
    print("First-purchase day, 10th percentile / median / 90th percentile; 50 runs per profile, with no goals, weather, size, rarity or totems.")
    print("| Profile | U1 | U2 | U3 | U4 | U5 | U6 | U7 | U8 |")
    print("|---|---:|---:|---:|---:|---:|---:|---:|---:|")
    for profile in PROFILES:
        values = expansion_summary(profile, runs=50)
        cells = [f"{lo}/{med}/{hi}" if med < 999 else ">60" for lo, med, hi in values.values()]
        print(f"| {profile} | " + " | ".join(cells) + " |")
    row("Average, D56 gated with totem maximum-coverage assumption", "Average", totems=True, rule="gated", farm_policy="axe_tier", goals=True)
    row("Average, ungated historical counterfactual", "Average", rule="ungated", farm_policy="highest_under_chop_limit")
    print("\n## Sensitivity (Average profile)")
    print("| Change | Stone | Arcane | Obsidian | Supreme | Amber |")
    print("|---|---|---|---|---|---|")
    row("No rarity multipliers", "Average", rarity=False)
    row("No size roll", "Average", size=False)
    row("No weather or mutations", "Average", weather=False)
    row("No totems", "Average", totems=False)
    row("No daily/weekly goal rewards", "Average", goals=False, rule="gated", farm_policy="axe_tier")
    row("Loses 40% of stumps", "Average", lost=0.40)
    row("Loses no stumps", "Average", lost=0.0)
    print("\nPaid coin packs are calculated separately under D52; actual purchases are not assumed in progression simulation.")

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
    print("\n| Level | Upgrade price | Speed Points per 1-second haul |\n|---:|---:|---:|")
    for l, (price, out, _legacy_base) in enumerate(SPEED):
        print(f"| {l} | {format_short(price) if price else 'Free'} | {out} |")
    print("\n| Totem | Price | Bonus | Cooldown | Pays back (6 average trees) |\n|---|---|---|---|---|")
    for i in range(6):
        pay = TOTEM_PRICE[i] / (TOTEM_TREES * base_rate(i + 1) * avg_r * avg_s * TOTEM_BONUS[i]) / 3600
        print(f"| {TOTEM_NAMES[i]} | {format_short(TOTEM_PRICE[i])} | +{TOTEM_BONUS[i]:.0%} | {TOTEM_COOLDOWN_H[i]} h | {pay:.1f} h |")
    print("\n## D52 coin-pack illustration at the D80 Tier 6 Common Small reference (100,000 coins/s)")
    print("| Price | Income hours | Minimum grant | Calculated grant |")
    print("|---:|---:|---:|---:|")
    for price in PACKS_ROBUX:
        hours = 9 * price / 300
        print(f"| {price:,} Robux | {hours:.1f} | {PACK_MIN_PER_ROBUX * price:,} | {coin_pack_grant(PACK_EXAMPLE_INCOME_PER_S, price):,} |")
    print("\nPaid overflow is split into immediate balance credit plus a PurchaseId-keyed pending remainder above the 9Qa cap.")
    
    print("\n## Offline cap comparison (coins per 1 coin/s of eligible passive income)\n")
    print("| Away time / cap | Coins credited |")
    print("|---|---:|")
    for hours in (8, 9, 10):
        print(f"| {hours} hours | {offline_coins(1, hours * 3600, hours):,} |")
    print("\nThe 9-hour row is shown only to keep it visually separate from the approved 8-hour base and 10-hour maximum with the top totem extension.")
    sensitivity_tables()

if __name__ == "__main__":
    run_checks()
    failed = [n for n, ok in CHECKS if not ok]
    print(f"## Integrity checks: {len(CHECKS)-len(failed)} passed, {len(failed)} failed\n")
    for n, ok in CHECKS: print(f"- {'PASS' if ok else 'FAIL'}: {n}")
    tables()
    if "--no-sim" not in sys.argv:
        report(int(sys.argv[sys.argv.index('--runs') + 1]) if '--runs' in sys.argv else 200)
    sys.exit(1 if failed else 0)
