#!/usr/bin/env python3
"""D82 pet passive balance: expected uplift of time-based multiplier passives.

Calculation only (MOCK). Uptime is simulated: each check fires at its interval with
probability p; a fired buff lasts D minutes and a re-fire refreshes (does not stack).
Expected uplift = uptime x (multiplier - 1). Active multiplier is capped at 3.00 (D82).
Same-category pet buffs never multiply (D-Field 13 section 5), so the strongest pet per category sets the effect.
"""
import random

ACTIVE_CAP = 3.00
# Target expected uplift per passive by rarity (D82). Secret = each of its two passives.
TARGET = {"Common": 0.02, "Rare": 0.03, "Legendary": 0.05, "Mythical": 0.06, "Secret": 0.08}

def uptime(p, interval, duration, days=20000, seed=7):
    """Fraction of time a refresh-not-stack buff is active. Minutes as time unit."""
    rng = random.Random(seed)
    horizon = days * 24 * 60
    end = 0.0; active = 0.0; t = 0.0
    while t < horizon:
        if rng.random() < p:
            start = max(t, end)
            new_end = t + duration
            if new_end > start:
                active += new_end - start
                end = new_end
        t += interval
    return active / horizon

# (pet, rarity, category, p, interval_min, duration_min, current_multiplier)
TIME_PASSIVES = [
    ("Acorn Mouse", "Common", "income", 0.30, 8, 3, 1.15),
    ("Rootback Turtle", "Common", "axe", 0.25, 10, 3, 1.15),
    ("Everbound Guardian", "Common", "axe", 0.20, 14, 3, 1.20),
    ("Dewdrop Fawn", "Common", "speed", 0.25, 10, 3, 1.15),
    ("Emberpaw Wolf", "Common", "speed", 0.25, 10, 4, 1.15),
    ("Verdant Stag", "Legendary", "income", 0.20, 14, 3, 1.35),
    ("Thunderhorn Elk", "Rare", "speed", 0.20, 12, 4, 1.30),
    ("Runestone Ram", "Legendary", "axe", 0.20, 14, 4, 1.30),
    ("Ironbark Bear", "Legendary", "cooldown", 0.18, 15, 0, 0.0),  # not multiplicative: skipped
    ("Sunscale Drake", "Mythical", "income", 0.15, 20, 4, 1.50),
    ("Starveil Kitsune", "Legendary", "income", 0.20, 15, 4, 1.30),
    ("Astral Behemoth", "Legendary", "speed", 0.15, 18, 5, 1.35),
    ("Elderstone Behemoth", "Secret", "axe", 0.20, 24, 4, 1.60),
    ("Stormcrest Eagle", "Secret", "speed", 0.20, 24, 6, 1.80),
    ("Voidbloom Dragon", "Secret", "income", 0.30, 20, 30, 3.30),
]

def balanced(rarity, p, interval, duration):
    if duration == 0:
        return None
    u = uptime(p, interval, duration)
    target = TARGET[rarity]
    m = min(ACTIVE_CAP, 1 + target / u) if u > 0 else ACTIVE_CAP
    achieved = u * (m - 1)
    return u, m, achieved

if __name__ == "__main__":
    print("| Pet | Rarity | Category | Uptime | Current x | Current uplift | New active x | New uplift |")
    print("|---|---|---|---:|---:|---:|---:|---:|")
    for name, rarity, cat, p, iv, dur, cur in TIME_PASSIVES:
        r = balanced(rarity, p, iv, dur)
        if r is None:
            print(f"| {name} | {rarity} | {cat} | - | - | - | - | not multiplicative |")
            continue
        u, m, a = r
        print(f"| {name} | {rarity} | {cat} | {u*100:.1f}% | x{cur:.2f} | {u*(cur-1)*100:.1f}% | x{m:.2f} | {a*100:.1f}% |")
