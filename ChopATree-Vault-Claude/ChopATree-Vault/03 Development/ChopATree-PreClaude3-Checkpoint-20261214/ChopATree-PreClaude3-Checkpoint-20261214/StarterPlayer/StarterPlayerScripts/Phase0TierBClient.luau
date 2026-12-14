--!strict
-- TEST EXPERIENCE ONLY. Controls the synthetic Tier B session-lock probe.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local remotes = ReplicatedStorage:WaitForChild("Remotes", 30)
if not remotes then
	warn("[P0-TIER-B] Remotes folder was not created.")
	return
end
local remote = remotes:WaitForChild("Phase0TierBControl", 30)
if not remote or not remote:IsA("RemoteEvent") then
	warn("[P0-TIER-B] Tier B control remote is missing.")
	return
end
local controlRemote = remote :: RemoteEvent

local gui = Instance.new("ScreenGui")
gui.Name = "Phase0TierBControls"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.DisplayOrder = 20
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.AnchorPoint = Vector2.new(0.5, 0)
panel.Position = UDim2.fromScale(0.5, 0.42)
panel.Size = UDim2.new(0.92, 0, 0, 280)
panel.BackgroundColor3 = Color3.fromRGB(20, 28, 38)
panel.BackgroundTransparency = 0.04
panel.BorderSizePixel = 0
panel.Parent = gui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = panel

local title = Instance.new("TextLabel")
title.Name = "Title"
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(12, 8)
title.Size = UDim2.new(1, -24, 0, 26)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.TextColor3 = Color3.fromRGB(245, 248, 252)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Text = "PHASE 0 — TIER B SESSION TEST"
title.Parent = panel

local status = Instance.new("TextLabel")
status.Name = "Status"
status.BackgroundTransparency = 1
status.Position = UDim2.fromOffset(12, 38)
status.Size = UDim2.new(1, -24, 0, 112)
status.Font = Enum.Font.Gotham
status.TextSize = 13
status.TextWrapped = true
status.TextYAlignment = Enum.TextYAlignment.Top
status.TextXAlignment = Enum.TextXAlignment.Left
status.TextColor3 = Color3.fromRGB(225, 234, 244)
status.Text = "Choose A on the first live server. After it reports LOCK HELD, join a second server and choose B."
status.Parent = panel

local function makeButton(name: string, text: string, xScale: number): TextButton
	local button = Instance.new("TextButton")
	button.Name = name
	button.Position = UDim2.new(xScale, 0, 0, 166)
	button.Size = UDim2.new(0.48, 0, 0, 48)
	button.BackgroundColor3 = Color3.fromRGB(54, 92, 130)
	button.BorderSizePixel = 0
	button.Font = Enum.Font.GothamBold
	button.TextSize = 15
	button.TextColor3 = Color3.new(1, 1, 1)
	button.Text = text
	button.AutoButtonColor = true
	button.Parent = panel
	local buttonCorner = Instance.new("UICorner")
	buttonCorner.CornerRadius = UDim.new(0, 8)
	buttonCorner.Parent = button
	return button
end

local startA = makeButton("StartA", "ACQUIRE AS A", 0.01)
local startB = makeButton("StartB", "ATTEMPT AS B", 0.51)
local inspect = makeButton("InspectRecords", "INSPECT OLD RECORDS", 0.26)
inspect.Position = UDim2.new(0.26, 0, 0, 222)
inspect.Size = UDim2.new(0.48, 0, 0, 42)
inspect.BackgroundColor3 = Color3.fromRGB(92, 105, 70)
startA.Activated:Connect(function()
	status.Text = "Requesting role A on this server..."
	controlRemote:FireServer("A")
end)
startB.Activated:Connect(function()
	status.Text = "Requesting role B on this server..."
	controlRemote:FireServer("B")
inspect.Activated:Connect(function()
	status.Text = "Reading the existing synthetic records without starting a session..."
	controlRemote:FireServer("INSPECT")
end)
end)
controlRemote.OnClientEvent:Connect(function(message: string)
	status.Text = message
end)