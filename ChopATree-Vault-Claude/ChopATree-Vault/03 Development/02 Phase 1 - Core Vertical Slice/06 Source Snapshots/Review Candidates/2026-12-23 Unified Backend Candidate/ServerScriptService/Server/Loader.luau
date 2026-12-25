--!strict
-- Starts services in a fixed order: every init() runs first, then every start(). A failure stops the boot loudly.
local Loader = {}

local services: { [string]: any } = {}

function Loader.start(order: { ModuleScript })
	local loaded: { { name: string, service: any } } = {}
	for _, moduleScript in ipairs(order) do
		local ok, result = pcall(require, moduleScript)
		if not ok then
			error(("[Loader] could not require %s: %s"):format(moduleScript.Name, tostring(result)), 0)
		end
		services[moduleScript.Name] = result
		table.insert(loaded, { name = moduleScript.Name, service = result })
	end
	for _, phase in ipairs({ "init", "start" }) do
		for _, entry in ipairs(loaded) do
			local fn = entry.service[phase]
			if type(fn) == "function" then
				local t0 = os.clock()
				local ok, err = pcall(fn)
				if not ok then
					error(("[Loader] %s.%s failed: %s"):format(entry.name, phase, tostring(err)), 0)
				end
				print(("[Loader] %s.%s ok (%.0f ms)"):format(entry.name, phase, (os.clock() - t0) * 1000))
			end
		end
	end
end

-- Runs start(); if any service fails, no one is allowed to play on this server.
function Loader.boot(order: { ModuleScript }, players: any): boolean
	local ok, err = pcall(Loader.start, order)
	if ok then
		return true
	end
	-- Reported on its own thread so it still reaches Output and the Error Report.
	task.spawn(error, tostring(err), 0)
	local function refuse(player: any)
		player:Kick("This server failed to start. Please join another server.")
	end
	players.PlayerAdded:Connect(refuse)
	for _, player in ipairs(players:GetPlayers()) do
		refuse(player)
	end
	return false
end

function Loader.get(name: string): any
	local service = services[name]
	if service == nil then
		error("[Loader] unknown service " .. name, 2)
	end
	return service
end

return Loader
