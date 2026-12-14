--!strict
-- TEST EXPERIENCE ONLY. Real client-to-server RemoteEvent tests T2 (validation) and T3 (rate limit).
-- Build TA2: tests run on button press; the server's counters come back as a REPORT with a verdict.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local CLIENT_BUILD = "TA2-20261214-1"

local gui = Instance.new("ScreenGui")
gui.Name = "Phase0TierAStatus"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.AnchorPoint = Vector2.new(0.5, 0)
panel.Position = UDim2.fromScale(0.5, 0.04)
panel.Size = UDim2.new(0.92, 0, 0, 215)
panel.BackgroundColor3 = Color3.fromRGB(20, 28, 38)
panel.BackgroundTransparency = 0.08
panel.BorderSizePixel = 0
panel.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = panel

local label = Instance.new("TextLabel")
label.Name = "Status"
label.BackgroundTransparency = 1
label.Position = UDim2.fromOffset(12, 8)
label.Size = UDim2.new(1, -24, 0, 110)
label.Font = Enum.Font.GothamSemibold
label.TextSize = 14
label.TextWrapped = true
label.TextColor3 = Color3.fromRGB(235, 242, 250)
label.TextXAlignment = Enum.TextXAlignment.Left
label.TextYAlignment = Enum.TextYAlignment.Top
label.Text = "CHOP A TREE — PHASE 0 TEST (client " .. CLIENT_BUILD .. ")\nTier A: waiting for server remotes..."
label.Parent = panel

local function setStatus(text: string)
	label.Text = "CHOP A TREE — PHASE 0 TEST (client " .. CLIENT_BUILD .. ")\n" .. text
end

local folder = ReplicatedStorage:WaitForChild("Remotes", 20)
if not folder then
	setStatus("FAIL: server Remotes folder did not appear.")
	return
end
local probe = folder:WaitForChild("Phase0Probe", 20) :: RemoteEvent?
local rateProbe = folder:WaitForChild("Phase0RateProbe", 20) :: RemoteEvent?
local ctl = folder:WaitForChild("Phase0ProbeCtl", 20) :: RemoteEvent?
local resultEvent = folder:WaitForChild("Phase0ProbeResult", 20) :: RemoteEvent?
local reportEvent = folder:WaitForChild("Phase0ProbeReport", 20) :: RemoteEvent?
if not probe or not rateProbe or not ctl or not resultEvent or not reportEvent then
	setStatus("FAIL: probe remotes did not appear.")
	return
end

local currentTest = ""
local busy = false

local function verdict(valid: number, rate: number, strikes: number): string
	if currentTest == "T2" then
		return if valid == 1 and rate == 0 and strikes == 4
			then "T2 PASS: 1 valid handled, 4 invalid rejected before the handler (strikes=4)."
			else "T2 FAIL: expected valid=1 rate=0 strikes=4."
	elseif currentTest == "T3a" then
		return if rate == 15 and strikes == 0
			then "T3a PASS: legitimate 1 call / 2 s cadence, 15 handled, 0 strikes."
			else "T3a FAIL: expected rate=15 strikes=0 (a stall or rate-limit hit on a legit pattern)."
	elseif currentTest == "T3b" then
		return if rate >= 3 and rate <= 4 and strikes == 10 - rate
			then "T3b PASS: burst of 10 limited to " .. rate .. " handled; " .. strikes .. " rejected."
			else "T3b FAIL: expected 3-4 handled and the rest rejected."
	end
	return "No test selected."
end

reportEvent.OnClientEvent:Connect(function(message: string)
	local valid = tonumber(string.match(message, "valid=(%d+)"))
	local rate = tonumber(string.match(message, "rate=(%d+)"))
	local strikes = tonumber(string.match(message, "strikes=(%d+)"))
	if valid ~= nil and rate ~= nil and strikes ~= nil then
		setStatus(message .. "\n" .. verdict(valid, rate, strikes))
		busy = false
	else
		setStatus(message)
	end
end)

resultEvent.OnClientEvent:Connect(function(message: string)
	-- Informational only; the verdict comes from the server counters in the REPORT.
	print("[P0-TIER-A client] " .. message)
end)

local function makeButton(text: string, xScale: number): TextButton
	local button = Instance.new("TextButton")
	button.Size = UDim2.new(0.31, 0, 0, 48)
	button.Position = UDim2.new(xScale, 0, 0, 140)
	button.BackgroundColor3 = Color3.fromRGB(54, 92, 130)
	button.BorderSizePixel = 0
	button.Font = Enum.Font.GothamBold
	button.TextSize = 13
	button.TextWrapped = true
	button.TextColor3 = Color3.new(1, 1, 1)
	button.Text = text
	button.Parent = panel
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, 8)
	c.Parent = button
	return button
end

local function begin(testName: string, description: string): boolean
	if busy then
		setStatus("Busy: wait for the current test to finish.")
		return false
	end
	busy = true
	currentTest = testName
	setStatus(testName .. ": " .. description)
	ctl:FireServer("RESET")
	task.wait(1.2)
	return true
end

local function finish()
	task.wait(1.5)
	ctl:FireServer("REPORT")
end

makeButton("T2 VALIDATION", 0.01).Activated:Connect(function()
	task.spawn(function()
		if not begin("T2", "1 valid + 4 invalid calls...") then return end
		probe:FireServer("mobile-probe")
		task.wait(0.4)
		probe:FireServer(123) -- wrong type
		task.wait(0.4)
		probe:FireServer(string.rep("x", 40)) -- over the 32-char limit
		task.wait(0.4)
		probe:FireServer("a", "b") -- too many arguments
		task.wait(0.4)
		probe:FireServer() -- missing argument
		finish()
	end)
end)

makeButton("T3a LEGIT CADENCE (30 s)", 0.345).Activated:Connect(function()
	task.spawn(function()
		if not begin("T3a", "15 calls, one every 2 s...") then return end
		for i = 1, 15 do
			rateProbe:FireServer("cadence")
			setStatus("T3a: sent " .. i .. " / 15")
			task.wait(2)
		end
		finish()
	end)
end)

makeButton("T3b BURST OF 10", 0.68).Activated:Connect(function()
	task.spawn(function()
		if not begin("T3b", "10 calls in one burst...") then return end
		for _ = 1, 10 do
			rateProbe:FireServer("burst")
		end
		finish()
	end)
end)

setStatus("Tier A ready. Tap a test. T2 = bad payloads, T3a = normal tapping, T3b = spam burst.")
