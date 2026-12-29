"""MOCK tests for D87: any axe can damage a Colossal; strong axes are capped at the Colossal's tier.
Pure arithmetic only: no Roblox. Run: python3 -m unittest test_d87_colossal_damage -v
"""
import math
import unittest

SWING = 0.6
WINDOW = 30 * 60

def event_hp(t):
    return 30000 * 3 ** (t - 1)

def hit(axe, t):
    return 10 * 3 ** (min(axe, t) - 1)  # D87 per-swing cap: never more than a tier-t axe

def fight_seconds(t, axes, uptime):
    dps = sum(hit(a, t) for a in axes) * uptime / SWING
    return event_hp(t) / dps

def seconds_to_reward(t, axe, uptime):
    return math.ceil(event_hp(t) * 0.10 / hit(axe, t)) * SWING / uptime

class D87Tests(unittest.TestCase):
    def test_every_axe_does_damage(self):
        for t in range(1, 7):
            for a in range(1, 7):
                self.assertGreater(hit(a, t), 0)

    def test_weak_axes_cannot_carry_a_fight(self):
        for t in range(3, 7):
            self.assertGreater(fight_seconds(t, [t - 2] * 6, 0.5), WINDOW)    # six players, two tiers below
            self.assertGreater(seconds_to_reward(t, t - 2, 0.5), WINDOW)      # cannot earn a reward
            self.assertLess(seconds_to_reward(t, t - 1, 0.5), WINDOW)         # one tier below still can

    def test_strong_axes_cannot_end_a_low_tier_event_instantly(self):
        for t in range(1, 7):
            self.assertGreaterEqual(fight_seconds(t, [6] * 6, 1.0), 300 - 1e-6)  # never under 5 minutes

    def test_matched_group_times(self):
        for t in range(1, 7):
            self.assertAlmostEqual(fight_seconds(t, [t] * 4, 0.5), 15 * 60)
            self.assertAlmostEqual(fight_seconds(t, [t] * 6, 0.5), 10 * 60)

    def test_one_tier_below_group_needs_help(self):
        self.assertGreater(fight_seconds(3, [2] * 4, 0.5), WINDOW)                  # 45 min alone
        self.assertLess(fight_seconds(3, [2, 2, 3, 3], 0.5), WINDOW)                # mixed group finishes

if __name__ == "__main__":
    unittest.main()
