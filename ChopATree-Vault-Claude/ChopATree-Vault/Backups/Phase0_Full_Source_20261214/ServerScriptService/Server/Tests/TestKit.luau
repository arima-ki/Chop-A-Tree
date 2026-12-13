--!strict
-- Result reporting for the Phase 0 tests. Tags: MOCK (fake or in-memory stand-ins), STUDIO (real Roblox services
-- inside a Studio run), LIVE-ONLY (cannot be proven in Studio: always SKIP with the reason, never PASS).
local TestKit = {}

type Counts = { PASS: number, FAIL: number, SKIP: number }
local total: Counts = { PASS = 0, FAIL = 0, SKIP = 0 }
local byModule: { [string]: Counts } = {}
local order: { string } = {}
local current = "?"

function TestKit.module(name: string)
	current = name
	if byModule[name] == nil then
		byModule[name] = { PASS = 0, FAIL = 0, SKIP = 0 }
		table.insert(order, name)
	end
end

local function emit(status: "PASS" | "FAIL" | "SKIP", tag: string, name: string, detail: string?)
	total[status] += 1
	byModule[current][status] += 1
	local line = ("[Phase0] %s [%s] %s: %s%s"):format(status, tag, current, name, detail and (" - " .. detail) or "")
	if status == "FAIL" then
		warn(line)
	else
		print(line)
	end
end

function TestKit.check(tag: string, name: string, condition: boolean, detail: string?)
	if condition then
		emit("PASS", tag, name, nil)
	else
		emit("FAIL", tag, name, detail)
	end
end

function TestKit.skip(tag: string, name: string, reason: string)
	emit("SKIP", tag, name, reason)
end

function TestKit.info(message: string)
	print(("[Phase0] INFO  %s: %s"):format(current, message))
end

function TestKit.summary()
	for _, name in ipairs(order) do
		local c = byModule[name]
		print(("[Phase0] MODULE %-10s pass %d  fail %d  skip %d"):format(name, c.PASS, c.FAIL, c.SKIP))
	end
	print(("[Phase0] DONE  %d passed, %d failed, %d skipped"):format(total.PASS, total.FAIL, total.SKIP))
end

return TestKit
