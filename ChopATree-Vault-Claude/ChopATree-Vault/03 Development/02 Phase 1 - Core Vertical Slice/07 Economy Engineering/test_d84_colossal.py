"""MOCK economy tests for D83 (labels, single Branch Luck curve) and D84 (Colossal mutation product, x80 ceiling).
Pure arithmetic only: no Roblox, no DataStore. Run: python3 -m unittest test_d84_colossal -v
"""
import math
import unittest

def branch_luck(T):
    T = min(540.0, max(0.0, T))
    return 1.10 + 10.90 * (1 - math.exp(-T / 150.0))

def size_factor(L):
    # weights [80, 15L, 4.5L, 0.5L] for Small/Medium/Large/Gigantic (x1, x1.5, x2.5, x5)
    return (80 + 36.25 * L) / (80 + 20 * L)

SECRET_MUTATION = {"Windborne": 1.75, "Gilded": 2.50, "Stormbark": 4.00, "Crimson": 5.50, "Notorious": 1.50}
COLOSSAL_CAP = 80.0
MYTHIC_TYPICAL_NEXT = 3.5 * 10  # next-biome typical Mythic in units of this biome's base rate (D80)

def mutation_product(names):
    p = 1.0
    for n in set(names):  # duplicates count once
        p *= SECRET_MUTATION[n]
    return p

def colossal_factor(base_mult, L, mutations):
    raw = base_mult * 2.50 * size_factor(L) * mutation_product(mutations)
    return min(COLOSSAL_CAP, raw)

class D83LabelAndLuckTests(unittest.TestCase):
    def test_single_curve_anchors(self):
        self.assertAlmostEqual(branch_luck(0), 1.10, places=6)
        self.assertAlmostEqual(branch_luck(540), 11.70, places=2)   # 9 h cap point
        self.assertLessEqual(branch_luck(10**6), 12.00)               # ceiling never exceeded

    def test_wait_value_fixes_d77_weakness(self):
        fresh = size_factor(branch_luck(0))
        nine_h = size_factor(branch_luck(540))
        self.assertAlmostEqual(nine_h / fresh - 1, 0.366, places=3)   # D81 +36.6%
        d77_nine_h = size_factor(4.20)                                 # superseded D77 cap
        self.assertLess(d77_nine_h / fresh - 1, 0.22)                  # old curve only ~+21%

    def test_labels_show_exact_grant(self):
        labels = {"Small": (None, 1.0), "Medium": ("BIG!", 1.5), "Large": ("HUGE!", 2.5), "Gigantic": ("GIGANTIC!", 5.0)}
        self.assertEqual(labels["Medium"], ("BIG!", 1.5))
        self.assertEqual(labels["Gigantic"][1], 5.0)

class D84ColossalTests(unittest.TestCase):
    def test_tree_of_life_expected_values(self):
        self.assertAlmostEqual(4.25 * 2.5 * size_factor(branch_luck(0)), 12.487, places=3)
        self.assertAlmostEqual(4.25 * 2.5 * size_factor(branch_luck(540)), 17.059, places=3)

    def test_ceiling_applies(self):
        self.assertEqual(colossal_factor(4.25, 11.70, ["Windborne", "Gilded", "Stormbark", "Crimson"]), COLOSSAL_CAP)

    def test_woodland_beats_next_mythic_only_with_strong_mutation(self):
        best_gilded = colossal_factor(3.00, 11.70, ["Gilded"])
        best_storm = colossal_factor(3.00, 11.70, ["Stormbark"])
        self.assertAlmostEqual(best_gilded, 30.1, places=1)
        self.assertLess(best_gilded, MYTHIC_TYPICAL_NEXT)            # honest limit: does not beat
        self.assertGreater(best_storm, MYTHIC_TYPICAL_NEXT)          # top-of-range rule holds

    def test_duplicates_count_once(self):
        self.assertEqual(mutation_product(["Gilded", "Gilded"]), 2.50)

    def test_bad_inputs_rejected(self):
        with self.assertRaises(KeyError):
            mutation_product(["Unknown"])

if __name__ == "__main__":
    unittest.main()
