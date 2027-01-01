#!/usr/bin/env python3
"""D90 pet passives balance model. MOCK calculations only; no live Roblox evidence."""
import random
import economy_model as model

TIME_PASSIVES = [
    # (pet, rarity, category, probability, interval_min, duration_min, active multiplier)
    ("Acorn Mouse", "Common", "income", 0.30, 8, 3, 1.18),
    ("Rootback Turtle", "Common", "axe", 0.25, 10, 3, 1.27),
    ("Everbound Guardian", "Common", "axe", 0.20, 14, 3, 1.47),
    ("Dewdrop Fawn", "Common", "speed", 0.25, 10, 3, 1.27),
    ("Emberpaw Wolf", "Common", "speed", 0.25, 10, 4, 1.20),
    ("Verdant Stag", "Legendary", "income", 0.20, 14, 3, 2.16),
    ("Thunderhorn Elk", "Rare", "speed", 0.20, 12, 4, 1.45),
    ("Runestone Ram", "Legendary", "axe", 0.20, 14, 4, 1.87),
    ("Sunscale Drake", "Mythical", "income", 0.15, 20, 4, 3.00),
    ("Starveil Kitsune", "Legendary", "income", 0.20, 15, 4, 1.94),
    ("Astral Behemoth", "Legendary", "speed", 0.15, 18, 5, 2.20),
    ("Elderstone Behemoth", "Secret", "axe", 0.20, 24, 4, 3.00),
    ("Stormcrest Eagle", "Secret", "speed", 0.20, 24, 6, 2.60),
    ("Voidbloom Dragon", "Secret", "income", 0.30, 20, 30, 1.20),
]

def uptime(p, interval, duration, days=20000, seed=7):
    rng = random.Random(seed)
    horizon = days * 24 * 60
    end = active = 0.0
    t = 0.0
    while t < horizon:
        if rng.random() < p:
            start = max(t, end)
            new_end = t + duration
            if new_end > start:
                active += new_end - start
                end = new_end
        t += interval
    return active / horizon

def balanced(rarity, p, interval, duration, seed=7):
    if duration <= 0:
        return None
    u = uptime(p, interval, duration, seed=seed)
    target = {"Common": 0.02, "Rare": 0.03, "Legendary": 0.05,
              "Mythical": 0.06, "Secret": 0.08}[rarity]
    active_multiplier = min(3.0, 1.0 + target / u) if u > 0 else 3.0
    return u, active_multiplier, u * (active_multiplier - 1.0)

def report():
    print("| Pet | Rarity | Category | Uptime | Active × | Expected uplift |")
    print("|---|---|---|---:|---:|---:|")
    for name, rarity, category, chance, interval, duration, multiplier in TIME_PASSIVES:
        values = balanced(rarity, chance, interval, duration)
        if values is None:
            print(f"| {name} | {rarity} | {category} | — | — | support effect |")
        else:
            uptime_value, active, uplift = values
            print(f"| {name} | {rarity} | {category} | {uptime_value*100:.1f}% | ×{multiplier:.2f} approved / ×{active:.2f} model | {uplift*100:.1f}%")
    print("\n## D90 Branch-mutation passives (one global check per equipped pet)")
    print("| Pet rarity | Nine-hour expected applications | Intervals | Chance per check |")
    print("|---|---:|---:|---:|")
    for rarity, interval in (("Rare", 15), ("Rare", 18), ("Mythical", 20), ("Mythical", 22),
                             ("Secret", 30), ("Secret", 20)):
        print(f"| {rarity} | {model.PET_MUTATION_TARGETS[rarity]:.2f} | {interval} min | {model.pet_mutation_check_probability(rarity, interval)*100:.4f}% |")
    print("\n## Six-pet mutation team distribution (20,000 seeded MOCK runs, 9 eligible online hours)")
    print("| Eligible Branches | Expected applications/run | Branches with any pet mutation | Mean pet mutation factor/Branch |")
    print("|---:|---:|---:|---:|")
    for count in (1, 8, 40):
        result = model.pet_mutation_team_simulation(count, runs=20000, seed=7)
        print(f"| {count} | {result['expected_applications_per_run']:.3f} | {result['share_branches_mutated']*100:.1f}% | ×{result['mean_pet_mutation_factor_per_branch']:.4f} |")

if __name__ == "__main__":
    report()
