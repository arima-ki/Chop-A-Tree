--!strict
local log = require(script.Parent.FixtureLog)
return {
	init = function() table.insert(log, "A.init") end,
	start = function() table.insert(log, "A.start") end,
}
