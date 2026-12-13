--!strict
local log = require(script.Parent.FixtureLog)
return {
	init = function() table.insert(log, "B.init") end,
	start = function() table.insert(log, "B.start") end,
}
