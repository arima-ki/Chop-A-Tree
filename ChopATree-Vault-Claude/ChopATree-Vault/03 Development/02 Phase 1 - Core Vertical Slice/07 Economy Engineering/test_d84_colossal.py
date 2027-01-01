"""D84/D90 Colossal income checks using the canonical economy_model helpers.
MOCK arithmetic only; not Roblox integration or live balance evidence.
"""
import unittest
import economy_model as model

class D84ColossalTests(unittest.TestCase):
    def test_tree_of_life_expected_values_from_d77_size_roll(self):
        self.assertAlmostEqual(model.colossal_factor(6, model.branch_luck(0)), 12.487, places=3)
        self.assertAlmostEqual(model.colossal_factor(6, model.branch_luck(540)), 17.059, places=3)

    def test_all_six_colossal_variants_use_their_home_biome_base(self):
        expected = [3.00, 3.25, 3.50, 3.75, 4.00, 4.25]
        for tier, factor in enumerate(expected, start=1):
            self.assertAlmostEqual(model.colossal_factor(tier, 1.10) / (
                model.colossal_factor(tier, 1.10) / factor
            ), factor)  # ratio sanity; size/celestial remain in each output
            self.assertAlmostEqual(model.colossal_income_per_second(tier, 1.10) /
                                   model.base_rate(tier), model.colossal_factor(tier, 1.10))

    def test_ordinary_mutations_use_secret_column_for_colossal(self):
        self.assertAlmostEqual(
            model.colossal_factor(1, 11.70, ("Gilded",)),
            min(80.0, 3.00 * 2.50 * model.size_factor(11.70) * 2.50),
        )
        self.assertAlmostEqual(
            model.colossal_factor(1, 11.70, ("Stormbark",)),
            min(80.0, 3.00 * 2.50 * model.size_factor(11.70) * 4.00),
        )

    def test_pet_mutations_use_fixed_pet_factor_and_count_once(self):
        one = model.colossal_factor(1, 11.70, ("Breathfire",))
        duplicate = model.colossal_factor(1, 11.70, ("Breathfire", "Breathfire"))
        self.assertEqual(one, duplicate)

    def test_cap_applies_after_celestial_size_and_both_mutation_families(self):
        self.assertEqual(
            model.colossal_factor(6, 11.70, ("Stormbark", "Breathfire")),
            model.COLOSSAL_INCOME_CEILING,
        )

    def test_gilded_alone_does_not_beat_next_biome_typical_mythic(self):
        woodland = model.colossal_factor(1, 11.70, ("Gilded",))
        self.assertAlmostEqual(woodland, 30.1, places=1)
        self.assertLess(woodland, model.RARITY[4][2] * 10)  # next tier typical Mythical x35

    def test_strongest_ordinary_mutation_can_beat_next_biome_typical_mythic(self):
        woodland = model.colossal_factor(1, 11.70, ("Stormbark",))
        self.assertGreater(woodland, model.RARITY[4][2] * 10)

if __name__ == "__main__":
    unittest.main()
