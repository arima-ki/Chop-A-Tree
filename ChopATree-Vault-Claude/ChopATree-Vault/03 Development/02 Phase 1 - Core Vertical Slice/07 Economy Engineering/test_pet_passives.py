"""D90 pet/passive and egg-acquisition model checks. MOCK only; no Roblox runtime or DataStore proof."""
import unittest
import economy_model as model

class D90PetPassiveTests(unittest.TestCase):
    def test_expected_nine_hour_mutation_applications_match_rarity_targets(self):
        expected = {
            ("Rare", 15): 0.35,
            ("Rare", 18): 0.35,
            ("Mythical", 20): 0.42,
            ("Mythical", 22): 0.42,
            ("Secret", 30): 0.50,
            ("Secret", 20): 0.50,
        }
        for (rarity, interval), target in expected.items():
            with self.subTest(rarity=rarity, interval=interval):
                self.assertAlmostEqual(
                    model.pet_mutation_check_probability(rarity, interval) * (540 // interval),
                    target,
                )

    def test_pet_mutation_team_is_one_global_check_per_pet_and_distributes(self):
        small = model.pet_mutation_team_simulation(branch_count=1, runs=3000, seed=7)
        full = model.pet_mutation_team_simulation(branch_count=40, runs=3000, seed=7)
        # One branch can receive each distinct pet mutation only once; a full plot
        # can spread each successful pet check to a different eligible specimen.
        self.assertGreater(small["expected_applications_per_run"], 1.80)
        self.assertLess(small["expected_applications_per_run"], 2.30)
        self.assertAlmostEqual(full["expected_applications_per_run"], 2.54, delta=0.10)
        self.assertGreater(full["share_branches_mutated"], 0.04)
        self.assertLess(full["share_branches_mutated"], small["share_branches_mutated"])

    def test_one_pet_cannot_apply_its_mutation_twice_to_one_branch(self):
        result = model.pet_mutation_team_simulation(branch_count=1, runs=1000, seed=8)
        # At most one successful application from each distinct pet; each pet mutation is unique.
        self.assertLessEqual(result["expected_applications_per_run"], len(model.PET_MUTATION_TEAM))

    def test_bonus_trait_probabilities_partition_only_compatible_traits(self):
        all_outcomes = model.bonus_trait_outcomes("Rare", ["Quickened", "Focused", "Resonant"])
        self.assertAlmostEqual(sum(all_outcomes.values()), 1.0)
        self.assertAlmostEqual(all_outcomes[None], 0.995)
        self.assertAlmostEqual(all_outcomes["Quickened"], 0.005 / 3)
        secret = model.bonus_trait_outcomes("Secret", [])
        self.assertEqual(secret, {None: 1.0})

    def test_free_egg_stock_and_hatch_schedule_are_explicit(self):
        self.assertEqual(model.PET_EGG_STOCK_CHANCES, (1.00, 0.60, 0.30, 0.15, 0.075, 0.03))
        self.assertEqual(model.PET_EGG_HATCH_MINUTES, (10, 20, 40, 60, 180, 360))
        self.assertEqual(model.PET_EQUIP_UPGRADE_PRICES, (19_200, 288_000, 2_880_000))
        self.assertEqual(model.PET_START_EQUIP, 3)
        self.assertEqual(model.PET_MAX_EQUIP, 6)
        self.assertEqual(model.PET_INVENTORY_CAP, 60)
        self.assertEqual(model.PET_EGG_INCUBATOR_SLOTS, 3)

    def test_pet_income_multiplier_is_inside_ordinary_tree_cap(self):
        raw = model.tree_multiplier(5, 5.0, ("Stormbark",), 1.0, 3.0)
        self.assertEqual(raw, model.INCOME_CEILING)

    def test_colossal_uses_secret_ordinary_mutation_and_pet_factor_under_x80(self):
        self.assertAlmostEqual(model.colossal_factor(6, 11.70, ("Stormbark",)), 68.234, places=2)
        self.assertEqual(model.colossal_factor(6, 11.70, ("Stormbark", "Breathfire")), 80.0)

if __name__ == "__main__":
    unittest.main()
