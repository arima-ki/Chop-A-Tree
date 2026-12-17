# Tier A client T3b verdict — no change required

The existing Tier A LocalScript T3b verdict is consistent with the narrowed validation-order candidate because the candidate preserves the current rate-limit strike behavior.

Observed Studio report after the narrowed candidate:
```
valid=0 rate=3 strikes=7
```

The ten-call burst is expected to handle 3 requests and reject 7; the current strike count remains 7. Do **not** change the LocalScript T3b expectation to zero strikes. The earlier proposed zero-strike expectation belonged to a superseded, unapproved rate-strike policy draft and has been withdrawn.

The LocalScript was not modified.
