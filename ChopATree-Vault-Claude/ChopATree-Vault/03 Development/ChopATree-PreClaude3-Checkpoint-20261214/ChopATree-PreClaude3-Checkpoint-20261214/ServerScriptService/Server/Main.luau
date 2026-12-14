--!strict
-- Isolated Tier A + Tier B acceptance boot. Data and ReceiptService are intentionally not started.
local server = script.Parent
print("[P0-TIER-AB] Boot sequence beginning.")
require(server.Loader).start({
	server.Net,
	server.Analytics,
	server.Phase0TierAProbe,
	server.Phase0TierBProbe,
})
print("[P0-TIER-AB] Tier A and Tier B probes started. Player Data and ReceiptService were not started.")