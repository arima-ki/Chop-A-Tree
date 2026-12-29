"""MOCK model of the D89 lobby floor stump. Replaces the D88 hand-off model.
Models the design only. It is not Luau and proves nothing about real DataStores or ProximityPrompts.
Run: python3 -m unittest test_d89_floor_stump -v
"""
import unittest

HOLD, TOLERANCE, SERVER_CAP = 5.0, 0.2, 24
SID = "stump-1"

class Server:
    def __init__(self):
        self.saved = {"A": {SID}, "B": set(), "C": set()}   # Stored stumps in each save
        self.floor = {}                                     # specimen -> owner (memory only)
        self.messages = []                                  # queued returns (persisted)

    def drop(self, owner, sid, save_ok=True):
        if sid not in self.saved[owner] or owner in self.floor.values() or len(self.floor) >= SERVER_CAP:
            return False
        if not save_ok:                                     # not confirmed: keep it, spawn nothing
            return False
        self.saved[owner].remove(sid)
        self.floor[sid] = owner
        return True

    def claim(self, who, sid, held_seconds, in_range=True):
        if sid not in self.floor or not in_range or held_seconds < HOLD - TOLERANCE:
            return False
        del self.floor[sid]
        self.saved[who].add(sid)
        return True

    def close(self):                                        # normal shutdown
        for sid, owner in list(self.floor.items()):
            del self.floor[sid]
            self.messages.append((owner, sid))

    def crash(self):
        self.floor.clear()

    def load(self, owner, deliveries=1):
        for _ in range(deliveries):                         # redelivery must not add a second copy
            for o, sid in self.messages:
                if o == owner:
                    self.saved[o].add(sid)
        self.messages = [m for m in self.messages if m[0] != owner]

def copies(s):
    return sum(SID in v for v in s.saved.values()) + (SID in s.floor) + sum(m[1] == SID for m in s.messages)

class D89Tests(unittest.TestCase):
    def test_drop_moves_stump_from_save_to_floor(self):
        s = Server()
        self.assertTrue(s.drop("A", SID))
        self.assertEqual((s.saved["A"], copies(s)), (set(), 1))

    def test_unconfirmed_save_keeps_stump_with_owner(self):
        s = Server()
        self.assertFalse(s.drop("A", SID, save_ok=False))
        self.assertEqual(s.saved["A"], {SID})

    def test_short_hold_and_out_of_range_are_refused(self):
        s = Server(); s.drop("A", SID)
        self.assertFalse(s.claim("B", SID, held_seconds=1.0))
        self.assertFalse(s.claim("B", SID, held_seconds=5.0, in_range=False))
        self.assertIn(SID, s.floor)

    def test_first_full_hold_wins(self):
        s = Server(); s.drop("A", SID)
        self.assertTrue(s.claim("B", SID, 5.0))
        self.assertFalse(s.claim("C", SID, 5.0))
        self.assertEqual(copies(s), 1)

    def test_owner_can_retrieve_with_same_hold(self):
        s = Server(); s.drop("A", SID)
        self.assertTrue(s.claim("A", SID, 5.0))
        self.assertEqual(s.saved["A"], {SID})

    def test_server_close_returns_stump_once(self):
        s = Server(); s.drop("A", SID); s.close()
        self.assertFalse(s.claim("B", SID, 5.0))
        s.load("A", deliveries=2)
        self.assertEqual((s.saved["A"], copies(s)), ({SID}, 1))

    def test_one_floor_stump_per_owner(self):
        s = Server(); s.saved["A"].add("stump-2")
        self.assertTrue(s.drop("A", SID))
        self.assertFalse(s.drop("A", "stump-2"))

    def test_known_limit_server_crash_loses_floor_stump(self):
        s = Server(); s.drop("A", SID); s.crash(); s.load("A")
        self.assertEqual(copies(s), 0)                      # documented risk

if __name__ == "__main__":
    unittest.main()
