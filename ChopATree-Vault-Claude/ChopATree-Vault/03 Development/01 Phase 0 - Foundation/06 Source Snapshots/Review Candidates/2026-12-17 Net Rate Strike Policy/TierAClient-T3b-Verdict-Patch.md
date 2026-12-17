# Tier A client T3b verdict patch

The current Studio LocalScript is `StarterPlayer.StarterPlayerScripts.Phase0TierAClient`; it is not stored in the GitHub source-snapshot archive. Apply this tiny change only after the candidate `Net` module is installed in the isolated Phase 0 test place.

Current branch:

```luau
elseif currentTest == "T3b" then
    return if rate >= 3 and rate <= 4 and strikes == 10 - rate
        then "T3b PASS: burst of 10 limited to " .. rate .. " handled; " .. strikes .. " rejected."
        else "T3b FAIL: expected 3-4 handled and the rest rejected."
end
```

Expected candidate branch:

```luau
elseif currentTest == "T3b" then
    return if rate >= 3 and rate <= 4 and strikes == 0
        then "T3b PASS: burst of 10 limited to " .. rate .. " handled; remaining calls dropped; 0 strikes."
        else "T3b FAIL: expected 3-4 handled, remaining calls dropped, and 0 strikes."
end
```

T2 remains unchanged: one valid request plus four malformed requests should report `valid=1`, `rate=0`, `strikes=4`.
T3a remains unchanged: 15 valid cadence requests should report `rate=15`, `strikes=0`.
T3b should report 3-4 handled calls, the rest dropped, and zero strikes because ten attempted calls remain below the 3x sustained-abuse threshold.

**This is a patch note only. The LocalScript has not been changed or tested.**
