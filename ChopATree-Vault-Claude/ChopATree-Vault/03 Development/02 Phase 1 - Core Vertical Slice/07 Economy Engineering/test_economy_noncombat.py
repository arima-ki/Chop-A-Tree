"""Focused non-combat checks for economy_model.py.

Run from this folder:
    python -m unittest -v test_economy_noncombat.py

This file tests deterministic economy helpers and numerical boundaries. It includes finalized D43-D58 values, D69 plot capacity and the D70 progression-priced expansion schedule. It does not claim Roblox Studio, DataStore, purchase,
global leaderboard, multiplayer or LIVE verification.
"""
import itertools
import math
import unittest

import economy_model as model


class NonCombatEconomyTests(unittest.TestCase):
    def test_d69_plot_capacity_and_d70_expansion_price_schedule(self):
        self.assertEqual(model.PLOT_START, 8)
        self.assertEqual(model.PLOT_STEP, 4)
        self.assertEqual(model.EXPANSIONS, 8)
        self.assertEqual(model.PLOT_START + model.PLOT_STEP * model.EXPANSIONS, 40)
        self.assertEqual(
            model.EXPANSION_PRICES,
            (19_000, 19_000, 580_000, 720_000, 12_000_000,
             170_000_000, 2_300_000_000, 2_600_000_000),  # [D80] tier ratio 10
        )
        self.assertEqual(model.derive_expansion_prices(), model.EXPANSION_PRICES)
        self.assertEqual(model.round_significant_half_up(22_500_000_000, 2), 23_000_000_000)
        self.assertEqual(model.round_significant_half_up(242_500, 2), 240_000)
        self.assertEqual(sum(model.EXPANSION_PRICES), 5_083_338_000)  # [D80] was 1_494_123_200_480_000 under ratio 125
        self.assertLessEqual(max(model.EXPANSION_PRICES), model.PRICE_CAP)
        self.assertEqual(model.EXPANSION_EXPECTED_AXE_TIERS, (2, 2, 3, 3, 4, 5, 6, 6))
        self.assertEqual(model.EXPANSION_TARGET_AFFORD_MINUTES, (4, 4, 6, 6, 8, 10, 12, 12))
        details = model.expansion_price_details()
        self.assertAlmostEqual(details[0]["affordability_minutes"], 4.0, delta=0.1)  # [D80] 2-significant-figure rounding
        self.assertAlmostEqual(details[-1]["marginal_payback_minutes"], 108.3333333333)  # [D80] recalculated at tier ratio 10
        self.assertIsNone(model.expansion_price(-1))
        self.assertIsNone(model.expansion_price(8))

    def test_rarity_weights_total_100_percent(self):
        self.assertAlmostEqual(sum(row[1] for row in model.RARITY), 100.0)

    def test_size_weights_total_100_percent(self):
        self.assertAlmostEqual(sum(row[2] for row in model.SIZES), 100.0)

    def test_size_odds_normalize_for_supported_luck_examples(self):
        for luck in (1.0, 1.5, 2.0, 4.0, 7.0):
            with self.subTest(luck=luck):
                self.assertAlmostEqual(sum(model.size_odds(luck)), 1.0, places=12)

    def test_x2_size_odds_match_existing_disclosure(self):
        observed = [round(probability * 100, 1) for probability in model.size_odds(2.0)]
        self.assertEqual(observed, [66.7, 25.0, 7.5, 0.8])

    def test_weighted_rarity_income_multiplier(self):
        average = sum(row[1] / 100 * row[2] for row in model.RARITY)
        self.assertAlmostEqual(average, 1.209, places=12)

    def test_weighted_legacy_size_multiplier(self):
        average = sum(probability * size[1]
                      for probability, size in zip(model.size_odds(), model.SIZES))
        self.assertAlmostEqual(average, 1.1625, places=12)

    def test_combined_average_rarity_and_size_multiplier(self):
        rarity_average = sum(row[1] / 100 * row[2] for row in model.RARITY)
        size_average = sum(probability * size[1]
                           for probability, size in zip(model.size_odds(), model.SIZES))
        self.assertAlmostEqual(rarity_average * size_average, 1.4054625, places=12)

    def test_mutation_bonuses_stack_additively(self):
        self.assertAlmostEqual(
            model.tree_multiplier(0, 1.0, ("Windborne", "Gilded")),
            2.5,
        )
        self.assertAlmostEqual(model.tree_multiplier(0, 1.0, ("Gilded",)), 2.0)
        self.assertAlmostEqual(
            model.tree_multiplier(2, 2.5, ("Gilded", "Breathfire", "Windborne")),
            13.78125,
        )

    def test_full_ordinary_mutation_catalog_and_bonuses(self):
        self.assertEqual(len(model.MUTATION), 14)
        self.assertTrue(all(len(values) == 6 and all(value >= 1 for value in values)
                            for values in model.MUTATION.values()))
        self.assertAlmostEqual(
            1 + sum(model.MUTATION[name][2] - 1 for name in ("Gilded", "Breathfire", "Windborne")),
            3.15,
        )

    def test_totem_modifier_is_applied_before_x40_cap(self):
        # Secret x Gigantic = 25; +100% totem would be 50, capped to 40.
        self.assertEqual(model.tree_multiplier(5, 5.0, (), 0.0), 25.0)
        self.assertEqual(model.tree_multiplier(5, 5.0, (), 1.0), 40.0)

    def test_all_14_mutation_full_stack_upper_bound_is_finite_and_capped(self):
        # Every approved mutation factor is >= x1. The full set is therefore
        # the monotonic upper bound for every subset; inspect all rarity/size/totem states.
        names = tuple(model.MUTATION)
        self.assertEqual(len(names), 14)
        cases_checked = 0
        for rarity_index, (_, size_multiplier, _), totem_bonus in itertools.product(
            range(6), model.SIZES, [0.0] + model.TOTEM_BONUS
        ):
            result = model.tree_multiplier(
                rarity_index, size_multiplier, names, totem_bonus
            )
            self.assertTrue(math.isfinite(result))
            self.assertGreaterEqual(result, 1.0)
            self.assertLessEqual(result, model.INCOME_CEILING)
            cases_checked += 1
        self.assertEqual(cases_checked, 168)

    def test_duplicate_mutation_input_is_rejected(self):
        with self.assertRaises(ValueError):
            model.tree_multiplier(0, 1.0, ("Gilded", "Gilded"))

    def test_unknown_mutation_input_is_rejected(self):
        with self.assertRaises(ValueError):
            model.tree_multiplier(0, 1.0, ("NotARealMutation",))

    def test_zero_size_multiplier_is_rejected(self):
        with self.assertRaises(ValueError):
            model.tree_multiplier(0, 0.0)

    def test_negative_size_multiplier_is_rejected(self):
        with self.assertRaises(ValueError):
            model.tree_multiplier(0, -1.0)

    def test_nonfinite_size_luck_is_rejected(self):
        with self.assertRaises(ValueError):
            model.size_odds(math.inf)

    def test_negative_coin_amount_is_rejected(self):
        with self.assertRaises(ValueError):
            model.add_coins(100, -1)

    def test_nan_coin_amount_is_rejected(self):
        with self.assertRaises(ValueError):
            model.add_coins(100, math.nan)

    def test_coin_balance_is_capped_at_nine_quadrillion(self):
        self.assertEqual(
            model.add_coins(model.COIN_CAP - 1, 10**20),
            model.COIN_CAP,
        )

    def test_coin_pack_exact_fit_is_identified(self):
        self.assertTrue(model.pack_fits(model.COIN_CAP - 100, 100))

    def test_paid_coin_pack_overflow_is_preserved_as_pending_remainder(self):
        self.assertEqual(model.split_paid_grant(model.COIN_CAP - 100, 250), (100, 150))

    def test_paid_coin_pack_that_fits_has_no_remainder(self):
        self.assertEqual(model.split_paid_grant(1_000, 250), (250, 0))

    def test_coin_pack_300_robux_is_the_nine_hour_anchor(self):
        self.assertEqual(model.coin_pack_grant(322_000, 300), 10_432_800_000)

    def test_coin_pack_payouts_follow_approved_robux_scaling(self):
        grants = [model.coin_pack_grant(322_000, price) for price in model.PACKS_ROBUX]
        self.assertEqual(grants, [1_738_800_000, 3_477_600_000, 10_432_800_000, 17_388_000_000, 34_776_000_000])

    def test_coin_pack_minimum_is_600_coins_per_robux(self):
        grants = [model.coin_pack_grant(0, price) for price in model.PACKS_ROBUX]
        self.assertEqual(grants, [30_000, 60_000, 180_000, 300_000, 600_000])

    def test_coin_pack_rejects_unapproved_price(self):
        with self.assertRaises(ValueError):
            model.coin_pack_grant(100, 75)

    def test_negative_coin_pack_income_is_rejected(self):
        with self.assertRaises(ValueError):
            model.pack_coins(-1, 9)

    def test_negative_offline_time_pays_zero(self):
        self.assertEqual(model.offline_coins(100, -5), 0)

    def test_offline_base_cap_is_eight_hours(self):
        self.assertEqual(model.offline_coins(1, 10**9), 8 * 3600)

    def test_top_totem_extension_reaches_ten_hours(self):
        self.assertEqual(model.offline_coins(1, 10**9, 10), 10 * 3600)

    def test_nonfinite_offline_income_is_rejected(self):
        with self.assertRaises(ValueError):
            model.offline_coins(math.inf, 3600)

    def test_oversized_integer_time_input_is_rejected(self):
        with self.assertRaises(ValueError):
            model.offline_coins(1, 10**1000)

    def test_zero_colossal_top_damage_does_not_divide_by_zero(self):
        self.assertEqual(model.colossal_coins(100, 3, 10, 0, 100), 0)

    def test_colossal_requires_ten_percent_of_maximum_event_hp(self):
        self.assertEqual(model.colossal_coins(100, 3, 9, 50, 100), 0)
        self.assertGreater(model.colossal_coins(100, 3, 10, 50, 100), 0)

    def test_colossal_top_contributor_receives_thirty_income_minutes(self):
        self.assertEqual(model.colossal_coins(100, 3, 50, 50, 100), model.reward_coins(30, 100, 3))

    def test_bloodmoon_is_event_only_not_an_ordinary_weather_roll(self):
        ordinary_names = {name for name, _ in model.WEATHER}
        self.assertNotIn("Crimson", ordinary_names)
        self.assertEqual(model.BLOODMOON_EVENT_STARTS_PER_HOUR, 1)
        self.assertEqual(model.WEATHER_LUCK["Crimson"], 7.0)

    def test_totem_prices_match_delegated_payback_formula_under_six_tree_assumption(self):
        for index in range(6):
            with self.subTest(totem=index + 1):
                expected = (
                    model.TOTEM_PAYBACK_H[index]
                    * 3600
                    * model.TOTEM_TREES
                    * model.base_rate(index + 1)
                    * model.TOTEM_BONUS[index]
                )
                self.assertLessEqual(abs(model.TOTEM_PRICE[index] / expected - 1), 0.03)

    def test_totem_payback_is_explicitly_only_a_six_tree_assumption(self):
        self.assertEqual(model.TOTEM_TREES, 6)
        self.assertEqual(model.TOTEM_MAX_COPIES, 2)
        # D45 ownership and copy caps are final; map radius and actual coverage remain unverified.

    def test_ordinary_weather_priority_model_yields_expected_event_rate(self):
        miss_probability = 1.0
        events_per_hour = []
        for _, probability in model.WEATHER:
            events_per_hour.append(12 * miss_probability * probability)
            miss_probability *= 1 - probability
        total_events = sum(events_per_hour)
        self.assertAlmostEqual(total_events, 4.5552, places=5)
        self.assertAlmostEqual(total_events * model.STRIKE_CHANCE, 1.1388, places=5)

    def test_extreme_speed_points_keep_walk_speed_finite_and_bounded(self):
        result = model.walk_speed(0, 1e308)
        self.assertTrue(math.isfinite(result))
        self.assertGreaterEqual(result, model.SPEED[0][2])
        self.assertLess(result, model.WALK_CAP)

    def test_overflowing_paid_speed_multiplier_is_rejected(self):
        with self.assertRaises(ValueError):
            model.haul_points(6, 1e308)

    def test_integrated_hauling_final_price_total(self):
        self.assertEqual(sum(row[0] for row in model.SPEED), 113_136_000_000)

    def test_raw_income_hours_helper_has_no_product_floor(self):
        self.assertEqual(model.pack_coins(0, 9), 0)


    def test_plot_income_defaults_to_d56_gate_with_explicit_ungated_comparison(self):
        plot = [(3, 0, 1.0, ())]
        owned = [0] * 7
        self.assertEqual(model.plot_income(plot, 1, owned), model.base_rate(1))
        self.assertEqual(model.plot_income(plot, 1, owned, gated=False), model.base_rate(3))
        self.assertEqual(model.plot_income(plot, 1, owned, gated=True), model.base_rate(1))

    def test_tree_income_defaults_to_d56_owned_axe_tier(self):
        self.assertEqual(model.tree_income(3, 1, 0, 1.0), model.base_rate(1))
        self.assertEqual(model.tree_income(3, 1, 0, 1.0, gated=False), model.base_rate(3))

    def test_simulation_defaults_to_finalized_d56_gated_rule(self):
        default = model.simulate("Average", 1234, full=False, days=1)
        explicit = model.simulate("Average", 1234, full=False, rule="gated", days=1)
        self.assertEqual(default, explicit)

    def test_finalized_d58_rarity_hp_adds_chop_time_before_delivery(self):
        self.assertEqual(model.rarity_chop_extra_seconds(3, 3, 0), 0)
        self.assertGreater(model.rarity_chop_extra_seconds(3, 3, 1), 0)
        self.assertGreater(
            model.rarity_chop_extra_seconds(3, 3, 5),
            model.rarity_chop_extra_seconds(3, 3, 1),
        )

    def test_rarity_chop_time_rejects_invalid_tiers_and_rarity(self):
        for args in ((0, 1, 0), (1, 7, 0), (1, 1, -1), (1, 1, 6)):
            with self.subTest(args=args):
                with self.assertRaises(ValueError):
                    model.rarity_chop_extra_seconds(*args)

    def test_simulation_rejects_unknown_progression_rule(self):
        with self.assertRaises(ValueError):
            model.simulate("Average", 1, rule="invented")

    def test_simulation_rejects_unknown_farm_policy(self):
        with self.assertRaises(ValueError):
            model.simulate("Average", 1, farm_policy="invented")

    def test_simulation_farm_policy_is_independent_from_income_gate(self):
        default = model.simulate("Average", 4321, full=False, days=1)
        explicit = model.simulate("Average", 4321, full=False, rule="gated", farm_policy="axe_tier", days=1)
        self.assertEqual(default, explicit)

    def test_simulation_can_disable_unmeasured_goal_completion_assumption(self):
        result = model.simulate("Average", 1234, full=True, goals=False, days=1)
        self.assertIn("got", result)
        with self.assertRaises(ValueError):
            model.simulate("Average", 1234, goals="always")

    def test_index_has_approved_milestone_markers_and_reward_minutes(self):
        self.assertEqual(model.INDEX_MILESTONES, (25, 50, 75, 100))
        self.assertEqual(model.INDEX_REWARD_MIN, {25: 30, 50: 60, 75: 120, 100: 240})

    def test_index_reward_helper_uses_income_basis_and_milestone_minutes(self):
        self.assertEqual(model.index_reward_coins(25, 0, 3), model.reward_coins(30, 0, 3))

    def test_index_reward_rejects_unknown_milestone(self):
        with self.assertRaises(ValueError):
            model.index_reward_coins(10, 100, 3)

    def test_tree_rarity_table_matches_d58_delegated_probabilities_and_multipliers(self):
        self.assertEqual([row[1] for row in model.RARITY], [61, 25, 10, 3, 0.9, 0.1])
        self.assertEqual([row[2] for row in model.RARITY], [1, 1.25, 1.75, 2.5, 3.5, 5])
        self.assertEqual([row[3] for row in model.RARITY], [1, 1.25, 1.5, 2, 3, 4])

    def test_base_size_distribution_matches_d58(self):
        observed = [round(probability * 100, 1) for probability in model.size_odds(1)]
        self.assertEqual(observed, [80.0, 15.0, 4.5, 0.5])

    def test_d43_contribution_threshold_is_ten_percent_rounded_up(self):
        self.assertEqual(model.tree_contribution_threshold(100), 10)
        self.assertEqual(model.tree_contribution_threshold(101), 11)
        with self.assertRaises(ValueError):
            model.tree_contribution_threshold(0)

    def test_d43_only_server_applied_damage_counts_toward_eligibility(self):
        self.assertTrue(model.stump_contributor_eligible(10, 100))
        self.assertFalse(model.stump_contributor_eligible(9, 100))

    def test_d43_stump_award_winner_uses_damage_and_deterministic_tie_break(self):
        contributors = [
            (101, 60, 2, True),
            (202, 60, 1, True),
            (303, 100, 0, False),
            (404, 9, 0, True),
        ]
        self.assertEqual(model.stump_award_winner(contributors, 100), 202)

    def test_d43_has_no_eligible_winner_if_all_qualifiers_disconnect(self):
        self.assertIsNone(model.stump_award_winner([(101, 100, 1, False)], 100))

    def test_d56_chopping_gate_allows_same_tier_or_one_tier_below(self):
        self.assertTrue(model.chop_allowed(1, 1))
        self.assertTrue(model.chop_allowed(1, 2))
        self.assertTrue(model.chop_allowed(5, 6))
        self.assertFalse(model.chop_allowed(1, 3))
        self.assertFalse(model.chop_allowed(3, 6))

    def test_d56_planted_tree_income_uses_lower_of_tree_and_owned_axe(self):
        self.assertEqual(model.paying_tier(6, 3), 3)
        self.assertEqual(model.paying_tier(3, 6), 3)

    def test_d57_pair_cooldown_blocks_repeat_progression_credit_within_30_minutes(self):
        self.assertTrue(model.theft_pair_credit_allowed(None, 1000))
        self.assertFalse(model.theft_pair_credit_allowed(1000, 2799))
        self.assertTrue(model.theft_pair_credit_allowed(1000, 2800))

    def test_d57_notorious_requires_two_completed_qualifying_thefts(self):
        self.assertFalse(model.notorious_eligible(0))
        self.assertFalse(model.notorious_eligible(1))
        self.assertTrue(model.notorious_eligible(2))

    def test_sensitivity_scenarios_cover_required_plot_and_progression_inputs(self):
        values = model.sensitivity_values()
        self.assertGreater(values["midgame_seven_t3_trees"], values["midgame_six_t3_trees"])
        self.assertGreater(values["late_40_t6_trees"], values["late_36_t6_trees"])
        self.assertGreater(values["late_40_one_extra_windborne"], values["late_40_t6_trees"])
        self.assertGreater(values["late_40_one_top_totem"], values["late_40_t6_trees"])
        self.assertGreater(values["offline_10h_per_coin_s"], values["offline_8h_per_coin_s"])
        self.assertEqual(values["near_cap_end"], model.COIN_CAP)

    def test_sensitivity_speed_table_contains_base_plus_six_permanent_levels(self):
        values = model.sensitivity_values()
        self.assertEqual(len(values["speed_levels"]), 7)
        outputs = [row[2] for row in values["speed_levels"]]
        self.assertEqual(outputs, sorted(outputs))
        self.assertEqual(outputs[-1], 240)

    def test_progression_report_formats_unreached_axes_as_over_60_days(self):
        sample = {
            2: (1, 1, 1),
            3: (1, 1, 1),
            4: (53, 57, 999),
            5: (999, 999, 999),
            6: (999, 999, 999),
        }
        rendered = model.fmt(sample)
        self.assertIn("57 (53–>60)", rendered)
        self.assertNotIn("999", rendered)

if __name__ == "__main__":
    unittest.main()


class D81D82RebalanceTests(unittest.TestCase):
    """[D81] Branch Luck curve, paid Luck doubling and [D82] pet balance guards. MOCK (Python model only)."""

    def test_branch_luck_anchor_values(self):
        self.assertAlmostEqual(model.branch_luck(0), 1.10)
        self.assertAlmostEqual(model.branch_luck(60), 4.694, places=3)
        self.assertAlmostEqual(model.branch_luck(540), 11.702, places=3)

    def test_branch_luck_is_monotonic_and_capped(self):
        values = [model.branch_luck(t) for t in range(0, 541, 15)]
        self.assertTrue(all(b >= a for a, b in zip(values, values[1:])))
        self.assertTrue(all(v <= model.BRANCH_LUCK_CAP for v in values))

    def test_branch_luck_rejects_bad_input(self):
        for bad in (-1, math.nan, math.inf, True, "60"):
            with self.assertRaises(ValueError):
                model.branch_luck(bad)

    def test_wait_value_matches_design_targets(self):
        base = model.size_factor(model.branch_luck(0)) if hasattr(model, "size_factor") else None
        self.assertIsNotNone(base)
        gain_9h = model.size_factor(model.branch_luck(540)) / base - 1
        gain_1h = model.size_factor(model.branch_luck(60)) / base - 1
        self.assertAlmostEqual(gain_1h, 0.224, delta=0.003)
        self.assertAlmostEqual(gain_9h, 0.366, delta=0.003)

    def test_paid_luck_doubles_natural_luck_and_never_drops_below_it(self):
        for t in (0, 20, 60, 240, 540):
            natural = model.branch_luck(t)
            paid = model.paid_luck_effective(natural)
            self.assertAlmostEqual(paid, natural * 2)
            self.assertGreater(model.size_factor(paid), model.size_factor(natural))

    def test_paid_luck_rejects_below_one(self):
        with self.assertRaises(ValueError):
            model.paid_luck_effective(0.5)


if __name__ == "__main__":
    unittest.main()
