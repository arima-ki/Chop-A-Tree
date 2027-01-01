"""MOCK tests for D83/D84/D86/D87/D93 Colossal, weather-luck and HP formulas.

Pure deterministic arithmetic only. No Roblox, DataStore, profile or LIVE calls.
Run: python -m unittest -v test_d84_colossal.py
"""
import math
import unittest


WEATHER_MUTATIONS = {
    "Windborne": 1.75,
    "Gilded": 2.50,
    "Stormbark": 4.00,
    "Crimson": 5.50,
    "Notorious": 1.50,
}
PET_MUTATIONS = {
    "Mossbound": 1.10,
    "Rootsong": 1.20,
    "Aurora Veil": 1.15,
    "Stoneheart": 1.25,
    "Tempest Crown": 1.25,
    "Phoenix Ash": 1.25,
    "Starlit Bloom": 1.30,
    "Eclipse Mark": 1.25,
    "Breathfire": 1.35,
}
COLOSSAL_MUTATIONS = {**WEATHER_MUTATIONS, **PET_MUTATIONS}
COLOSSAL_CAP = 80.0
ORDINARY_CAP = 40.0
CELESTIAL = 2.50
SWING_COOLDOWN_SECONDS = 0.6
ORDINARY_TREE_HP_BASE = 50.0
AXE_DAMAGE_BASE = 10.0


def branch_luck(active_minutes):
    """D81 curve. D77 active-equivalent time is capped at 540 minutes."""
    t = min(540.0, max(0.0, float(active_minutes)))
    return 1.10 + 10.90 * (1.0 - math.exp(-t / 150.0))


def effective_size_luck(branch_multiplier, *external_sources):
    """D93: external source bonuses add above x1, then multiply Branch Luck."""
    values = (branch_multiplier, *external_sources)
    if any(not math.isfinite(v) or v < 1.0 for v in values):
        raise ValueError("size-luck multipliers must be finite and >= 1")
    return branch_multiplier * (1.0 + sum(v - 1.0 for v in external_sources))


def size_distribution(luck):
    if not math.isfinite(luck) or luck < 1.0:
        raise ValueError("effective size luck must be finite and >= 1")
    weights = (80.0, 15.0 * luck, 4.5 * luck, 0.5 * luck)
    total = sum(weights)
    return tuple(weight / total for weight in weights)


def expected_size_factor(luck):
    """Expected income multiplier for x1, x1.5, x2.5 and x5 sizes."""
    return 1.0 + 0.5 * size_distribution(luck)[1] + 1.5 * size_distribution(luck)[2] + 4.0 * size_distribution(luck)[3]


def mutation_product(mutations):
    """D84 Colossal product. Repeated mutation types count once."""
    product = 1.0
    for name in set(mutations):
        if name not in COLOSSAL_MUTATIONS:
            raise ValueError(f"unknown Colossal mutation: {name}")
        product *= COLOSSAL_MUTATIONS[name]
    return product


SIZE_MULTIPLIERS = (1.0, 1.5, 2.5, 5.0)


def colossal_modifier(home_tier_base, size_multiplier, mutations):
    """D84 modifier for one specimen after its actual size is known."""
    raw = home_tier_base * size_multiplier * CELESTIAL * mutation_product(mutations)
    return min(COLOSSAL_CAP, raw)


def expected_colossal_modifier(home_tier_base, luck, mutations):
    """Probability-weighted expectation with the D84 cap applied per specimen."""
    probabilities = size_distribution(luck)
    return sum(
        probability * colossal_modifier(home_tier_base, size, mutations)
        for probability, size in zip(probabilities, SIZE_MULTIPLIERS)
    )


def colossal_cap_probability(home_tier_base, luck, mutations):
    """Probability that a specimen's actual size result reaches the D84 cap."""
    product = mutation_product(mutations)
    probabilities = size_distribution(luck)
    return sum(
        probability
        for probability, size in zip(probabilities, SIZE_MULTIPLIERS)
        if home_tier_base * size * CELESTIAL * product >= COLOSSAL_CAP
    )


def ordinary_tree_hp(home_tier):
    return ORDINARY_TREE_HP_BASE * (3.0 ** (home_tier - 1))


def colossal_hp(home_tier, hp_scale=600.0):
    return hp_scale * ordinary_tree_hp(home_tier)


def axe_damage(axe_tier, home_tier):
    """D87: any axe can hit; damage per swing is capped at the home-tier axe."""
    effective_tier = min(axe_tier, home_tier)
    return AXE_DAMAGE_BASE * (3.0 ** (effective_tier - 1))


def fight_minutes(home_tier, players, uptime, hp_scale=600.0, axe_tier=None):
    if players < 1 or not (0.0 < uptime <= 1.0):
        raise ValueError("players must be positive and uptime must be in (0, 1]")
    axe_tier = home_tier if axe_tier is None else axe_tier
    group_dps = players * axe_damage(axe_tier, home_tier) * uptime / SWING_COOLDOWN_SECONDS
    return colossal_hp(home_tier, hp_scale) / group_dps / 60.0


def reward_reach_minutes(home_tier, axe_tier, uptime, threshold=0.10, hp_scale=600.0):
    dps = axe_damage(axe_tier, home_tier) * uptime / SWING_COOLDOWN_SECONDS
    return colossal_hp(home_tier, hp_scale) * threshold / dps / 60.0


class D83BranchLuckTests(unittest.TestCase):
    def test_curve_anchors_and_active_time_cap(self):
        self.assertAlmostEqual(branch_luck(0), 1.10, places=8)
        self.assertAlmostEqual(branch_luck(540), 11.7021714253, places=8)
        self.assertAlmostEqual(branch_luck(10_000), branch_luck(540), places=12)
        self.assertLess(branch_luck(540), 12.0)  # x12 is a safety ceiling, not reached at T=540

    def test_expected_size_factor_anchors(self):
        self.assertAlmostEqual(expected_size_factor(branch_luck(0)), 1.1752451, places=6)
        self.assertAlmostEqual(expected_size_factor(branch_luck(540)), 1.6055223, places=6)


class D93SizeLuckTests(unittest.TestCase):
    def test_external_bonuses_add_above_one(self):
        result = effective_size_luck(7.99, 1.25, 1.50, 2.00, 1.30)
        self.assertAlmostEqual(result, 24.3695, places=8)

    def test_weather_only_probability_examples(self):
        expected = {
            ("Galewind", "fresh"): (70.80, 21.90, 6.57, 0.73),
            ("Galewind", "nine_hours"): (18.56, 61.08, 18.32, 2.04),
            ("Midas Rain", "fresh"): (64.52, 26.61, 7.98, 0.89),
            ("Midas Rain", "nine_hours"): (14.60, 64.05, 19.22, 2.14),
            ("Thunderstorm", "fresh"): (47.62, 39.29, 11.79, 1.31),
            ("Thunderstorm", "nine_hours"): (7.87, 69.10, 20.73, 2.30),
            ("Bloodmoon", "fresh"): (34.19, 49.36, 14.81, 1.65),
            ("Bloodmoon", "nine_hours"): (4.66, 71.51, 21.45, 2.38),
        }
        weather = {"Galewind": 1.5, "Midas Rain": 2.0, "Thunderstorm": 4.0, "Bloodmoon": 7.0}
        for (name, stage), target in expected.items():
            branch = branch_luck(0 if stage == "fresh" else 540)
            luck = effective_size_luck(branch, weather[name])
            actual = tuple(round(x * 100.0, 2) for x in size_distribution(luck))
            self.assertEqual(actual, target, (name, stage))
            self.assertAlmostEqual(sum(size_distribution(luck)), 1.0, places=12)

    def test_distribution_stays_normalized_for_all_external_sources(self):
        luck = effective_size_luck(branch_luck(540), 1.5, 2.0, 4.0, 7.0, 1.5, 2.0)
        self.assertAlmostEqual(sum(size_distribution(luck)), 1.0, places=12)
        self.assertTrue(all(p >= 0.0 for p in size_distribution(luck)))

    def test_invalid_luck_fails_closed(self):
        with self.assertRaises(ValueError):
            effective_size_luck(1.1, float("nan"))
        with self.assertRaises(ValueError):
            size_distribution(0.9)


class D84ColossalIncomeTests(unittest.TestCase):
    def test_tree_of_life_expected_base_income(self):
        base_factor = 4.25 * CELESTIAL * expected_size_factor(branch_luck(540))
        self.assertAlmostEqual(base_factor, 17.0587, places=4)
        self.assertAlmostEqual(base_factor * 100_000, 1_705_870, delta=100)

    def test_one_stormbark_expected_payout_caps_each_size_before_averaging(self):
        luck = branch_luck(540)
        factors = [
            colossal_modifier(4.25, size, ["Stormbark"])
            for size in SIZE_MULTIPLIERS
        ]
        self.assertEqual(factors, [42.5, 63.75, 80.0, 80.0])
        self.assertAlmostEqual(colossal_cap_probability(4.25, luck, ["Stormbark"]), 0.18631454065, places=9)
        expected = expected_colossal_modifier(4.25, luck, ["Stormbark"])
        self.assertAlmostEqual(expected, 61.3643472409, places=8)
        self.assertAlmostEqual(expected * 100_000, 6_136_434.7241, places=3)

    def test_one_crimson_expected_payout_caps_each_size_before_averaging(self):
        luck = branch_luck(540)
        factors = [
            colossal_modifier(4.25, size, ["Crimson"])
            for size in SIZE_MULTIPLIERS
        ]
        self.assertEqual(factors, [58.4375, 80.0, 80.0, 80.0])
        self.assertAlmostEqual(colossal_cap_probability(4.25, luck, ["Crimson"]), 0.74525816260, places=9)
        expected = expected_colossal_modifier(4.25, luck, ["Crimson"])
        self.assertAlmostEqual(expected, 74.5071291311, places=8)
        self.assertAlmostEqual(expected * 100_000, 7_450_712.9131, places=3)

    def test_woodland_cross_biome_examples_apply_cap_before_averaging(self):
        luck = branch_luck(540)
        stormbark = expected_colossal_modifier(3.0, luck, ["Stormbark"])
        gilded = expected_colossal_modifier(3.0, luck, ["Gilded"])
        self.assertAlmostEqual(stormbark, 46.861466, places=6)
        self.assertGreater(stormbark, 35.0)  # next-biome typical Mythical benchmark
        self.assertAlmostEqual(gilded, 29.847360, places=6)
        self.assertLess(gilded, 35.0)

    def test_full_fourteen_mutation_product_and_ceiling(self):
        all_names = list(COLOSSAL_MUTATIONS)
        self.assertEqual(len(all_names), 14)
        self.assertAlmostEqual(mutation_product(all_names), 939.0331878662109, places=8)
        self.assertEqual(
            [colossal_modifier(4.25, size, all_names) for size in SIZE_MULTIPLIERS],
            [COLOSSAL_CAP] * 4,
        )
        self.assertAlmostEqual(
            expected_colossal_modifier(4.25, branch_luck(540), all_names),
            COLOSSAL_CAP,
            places=10,
        )

    def test_mutation_duplicates_count_once(self):
        self.assertAlmostEqual(mutation_product(["Gilded", "Gilded", "Breathfire"]), 2.50 * 1.35, places=10)

    def test_unknown_mutations_rejected(self):
        with self.assertRaises(ValueError):
            mutation_product(["Unknown"])


class D86D87ColossalHpTests(unittest.TestCase):
    def test_hp_formula_tier_values(self):
        self.assertEqual(
            [colossal_hp(t) for t in range(1, 7)],
            [30_000, 90_000, 270_000, 810_000, 2_430_000, 7_290_000],
        )

    def test_six_hundred_times_group_completion(self):
        self.assertAlmostEqual(fight_minutes(1, 4, 0.5), 15.0, places=8)
        self.assertAlmostEqual(fight_minutes(1, 3, 0.5), 20.0, places=8)
        self.assertAlmostEqual(fight_minutes(1, 2, 0.5), 30.0, places=8)
        # HP and matched axe damage scale together, so duration is constant across tiers.
        for tier in range(1, 7):
            self.assertAlmostEqual(fight_minutes(tier, 4, 0.5), 15.0, places=8)

    def test_eight_hundred_times_candidate_is_too_slow(self):
        self.assertAlmostEqual(fight_minutes(1, 4, 0.5, hp_scale=800.0), 20.0, places=8)
        self.assertAlmostEqual(fight_minutes(1, 3, 0.5, hp_scale=800.0), 26.6666667, places=6)
        self.assertAlmostEqual(fight_minutes(1, 2, 0.5, hp_scale=800.0), 40.0, places=8)

    def test_d87_reward_reach_times(self):
        self.assertAlmostEqual(reward_reach_minutes(3, 3, 0.5), 6.0, places=8)
        self.assertAlmostEqual(reward_reach_minutes(3, 2, 0.5), 18.0, places=8)
        self.assertAlmostEqual(reward_reach_minutes(3, 1, 0.5), 54.0, places=8)

    def test_swing_damage_is_capped_at_home_tier(self):
        self.assertEqual(axe_damage(6, 1), 10.0)
        self.assertEqual(axe_damage(5, 3), 90.0)
        self.assertEqual(axe_damage(3, 3), 90.0)


if __name__ == "__main__":
    unittest.main()
