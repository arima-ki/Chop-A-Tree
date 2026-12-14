--!strict
-- TEST EXPERIENCE ONLY. Tier A transport / validation / rate-limit probe. No gameplay or data writes.
-- Build TA2: adds per-player counters and a REPORT so a phone can read the server-side result.
local Players = game:GetService("Players")
local Net = require(script.Parent.Net)
local Probe = {}

local BUILD_ID = "TA2-20261214-1"
local counts: { [Player]: { valid: number, rate: number } } = {}

local function countsFor(player: Player): { valid: number, rate: number }
	local c = counts[player]
	if c == nil then
		c = { valid = 0, rate = 0 }
		counts[player] = c
	end
	return c
end

function Probe.init()
	Net.defineClientEvent("Phase0ProbeResult")
	Net.defineClientEvent("Phase0ProbeReport")

	-- T2: one valid payload shape (string up to 32 chars). Anything else must never reach the handler.
	Net.register("Phase0Probe", {
		args = { Net.t.string(32) },
		rate = { count = 10, per = 5 },
		handler = function(player: Player, message: string)
			countsFor(player).valid += 1
			print(("[P0-TIER-A] valid client remote received from %s: %s"):format(player.Name, message))
			Net.send("Phase0ProbeResult", player, "PASS: server received the valid client request.")
		end,
	})

	-- T3: tight rate limit (3 calls per 5 s) so a burst is visibly limited.
	Net.register("Phase0RateProbe", {
		args = { Net.t.string(32) },
		rate = { count = 3, per = 5 },
		handler = function(player: Player, _message: string)
			countsFor(player).rate += 1
		end,
	})

	Net.register("Phase0ProbeCtl", {
		args = { Net.t.oneOf("RESET", "REPORT") },
		rate = { count = 6, per = 5 },
		handler = function(player: Player, action: string)
			if action == "RESET" then
				Net._test.cleanup(player) -- clears this player's strikes and rate buckets
				counts[player] = { valid = 0, rate = 0 }
				Net.send("Phase0ProbeReport", player, "RESET OK build=" .. BUILD_ID)
				return
			end
			local c = countsFor(player)
			local state = Net._test.state(player)
			Net.send("Phase0ProbeReport", player, ("REPORT build=%s job=%s placeVersion=%d valid=%d rate=%d strikes=%d"):format(
				BUILD_ID, string.sub(game.JobId, 1, 8), game.PlaceVersion, c.valid, c.rate, state.strikes
			))
		end,
	})

	Players.PlayerRemoving:Connect(function(player: Player)
		counts[player] = nil
	end)
	print("[P0-TIER-A] init build=" .. BUILD_ID)
end

function Probe.start()
	print("[P0-TIER-A] Probe service started. build=" .. BUILD_ID)
end

return Probe
