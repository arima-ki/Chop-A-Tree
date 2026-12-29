"""MOCK model of the D88 three-step stump hand-off, with a server crash after every step.
This models the design only. It is not Luau and proves nothing about real DataStores.
Run: python3 -m unittest test_d88_lobby_handoff -v
"""
import copy
import unittest

UNLOCK_AFTER = 600   # owner unlocks an unconfirmed transfer after 10 minutes
SID, TID = "stump-1", "transfer-1"

def fresh():
    return {"A": {"stumps": {SID: None}}, "B": {"stumps": {}, "received": {}}}

def run_claim(saved, crash_after=6, claimer_save_fails=False):
    """Steps: 1 lock, 2 save A, 3 grant (locked), 4 save B, 5 delete from A, 6 save A."""
    mem = copy.deepcopy(saved)
    def lock():   mem["A"]["stumps"][SID] = {"tid": TID, "at": 0}
    def save_a(): saved["A"] = copy.deepcopy(mem["A"])
    def grant():
        mem["B"]["stumps"][SID] = None
        mem["B"]["received"][TID] = 0
    def save_b():
        if claimer_save_fails:           # not confirmed in 5 minutes: claimer's copy is revoked
            del mem["B"]["stumps"][SID]
            del mem["B"]["received"][TID]
            return
        saved["B"] = copy.deepcopy(mem["B"])
    def delete():
        if TID in saved["B"]["received"]:   # only after the claimer's save is confirmed
            del mem["A"]["stumps"][SID]
    for i, step in enumerate([lock, save_a, grant, save_b, delete, save_a], start=1):
        if i > crash_after:
            break
        step()
    return saved

def recover(saved, now, read_ok=True):
    lock = saved["A"]["stumps"].get(SID)
    if lock is None or not read_ok:
        return
    if lock["tid"] in saved["B"]["received"]:
        del saved["A"]["stumps"][SID]
    elif now - lock["at"] >= UNLOCK_AFTER:
        saved["A"]["stumps"][SID] = None

def usable(saved):
    """(copies the owner can use, copies the claimer can use)"""
    a = 1 if SID in saved["A"]["stumps"] and saved["A"]["stumps"][SID] is None else 0
    b = 1 if SID in saved["B"]["stumps"] else 0
    return a, b

class D88HandoffTests(unittest.TestCase):
    def test_crash_after_every_step_leaves_exactly_one_copy(self):
        for k in range(7):
            with self.subTest(crash_after=k):
                s = run_claim(fresh(), crash_after=k)
                recover(s, now=1)
                self.assertLessEqual(sum(usable(s)), 1)       # never two, even at once
                recover(s, now=UNLOCK_AFTER + 1)
                self.assertEqual(sum(usable(s)), 1)           # never lost

    def test_completed_claim_goes_to_claimer(self):
        self.assertEqual(usable(run_claim(fresh())), (0, 1))

    def test_claimer_save_failure_returns_stump_to_owner(self):
        s = run_claim(fresh(), claimer_save_fails=True)
        recover(s, now=UNLOCK_AFTER + 1)
        self.assertEqual(usable(s), (1, 0))

    def test_owner_rejoins_before_claimer_save_stays_locked(self):
        s = run_claim(fresh(), crash_after=3)
        recover(s, now=30)
        self.assertEqual(usable(s), (0, 0))
        s["B"] = {"stumps": {SID: None}, "received": {TID: 0}}   # claimer's save lands later
        recover(s, now=60)
        self.assertEqual(usable(s), (0, 1))

    def test_unreadable_claimer_keeps_stump_locked(self):
        s = run_claim(fresh(), crash_after=4)
        recover(s, now=10**6, read_ok=False)
        self.assertEqual(usable(s), (0, 1))

    def test_claimer_passes_it_on_before_owner_returns(self):
        s = run_claim(fresh(), crash_after=4)
        del s["B"]["stumps"][SID]                                # given away again; log stays
        recover(s, now=10**6)
        self.assertEqual(usable(s), (0, 0))

    def test_recovery_can_run_twice(self):
        s = run_claim(fresh(), crash_after=4)
        recover(s, now=1); recover(s, now=2)
        self.assertEqual(usable(s), (0, 1))

    def test_known_limit_very_late_claimer_save_duplicates(self):
        s = run_claim(fresh(), crash_after=3)
        recover(s, now=UNLOCK_AFTER + 1)                          # owner unlocks
        s["B"] = {"stumps": {SID: None}, "received": {TID: 0}}   # save lands after that
        self.assertEqual(usable(s), (1, 1))                       # documented risk, not a pass for safety

if __name__ == "__main__":
    unittest.main()
