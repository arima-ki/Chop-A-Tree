# Version 89 Rustudio source snapshot — 2027-01-02

**Place:** ChopATree_Phase0_Test (PlaceId 122381743902063)
**PlaceVersion:** 89
**Capture:** Rustudio Edit mode, saved state; no Play or publish.
**Baseline:** GitHub main at a93570b39bae96f1ae3967ed9ffc7c0643dbc764.
**Purpose:** Exact source snapshot for the Version 89 implementation delta. This is not a complete place export and does not replace the Roblox place.

## `ReplicatedStorage.Shared.Config`

```luau
--!strict
-- Every tunable number lives here. Design authority: Nugget Concept Master Guide v1.5 and current owner decisions.
-- Change approved tuning here only; do not tune values inline.
-- DEVELOPMENT CANDIDATE: the store names and test place below are deliberately NOT production.

local function deepFreeze<T>(t: T): T
	if type(t) == "table" then
		for _, v in pairs(t :: any) do
			deepFreeze(v)
		end
		table.freeze(t :: any)
	end
	return t
end

local Config = {
	World = {
		-- Target only: Roblox's actual server limit is controlled by place settings.
		TargetMaxPlayersPerServer = 6,
		PlotIds = {
			"Plot_01",
			"Plot_02",
			"Plot_03",
			"Plot_04",
			"Plot_05",
			"Plot_06",
		},
		Biomes = {
			"Woodland",
			"Autumn Grove",
			"Sandstone Valley",
			"Crystal Peaks",
			"Twilight Forest",
			"Heaven's Garden",
		},
	},

	Net = {
		StrikesBeforeKick = 25,
		StrikeWindowSeconds = 60,
		RateStrikeMultiplier = 3,
		MaxStringLength = 200,
	},

	-- Master Guide section 7.3: calls allowed per `per` seconds, per player, per remote.
	RateLimits = {
		SwingAxe = { count = 2, per = 1 },
		SwingBat = { count = 1, per = 3 },
		PickupStump = { count = 4, per = 1 },
		ConvertAll = { count = 1, per = 1 },
		PlantSeed = { count = 4, per = 1 },
		WaterSeed = { count = 2, per = 1 },
		DestroyTree = { count = 2, per = 1 },
		StartTraining = { count = 1, per = 1 },
		StopTraining = { count = 1, per = 1 },
		Buy = { count = 2, per = 1 },
		-- Network anti-spam only. The real per-biome buy cooldown (Tier 1: 2 hours) is saved game state that the
		-- future totem handler enforces; prices and higher-tier cooldowns are still OPEN, so no handler exists.
		BuyTotem = { count = 1, per = 1 },
		PromptProduct = { count = 1, per = 2 },
		ClaimGoal = { count = 1, per = 1 },
	},

	Data = {
		-- Production (published main place, profile version 1) uses "PlayerData" / "Player_".
		-- Switching to those names is a separate, owner-approved adoption step.
		StoreName = "ChopATree_Dev_Profiles_v2",
		KeyPrefix = "Dev_Player_",
		ProfileVersion = 3,
		-- A live server refuses to load profiles anywhere except this test place (ChopATree_Phase0_Test),
		-- so publishing the candidate elsewhere by mistake cannot read or write profiles.
		AllowedLivePlaceIds = { 122381743902063 },
		MaxPurchaseHistory = 200, -- recent PurchaseIds kept in the profile
		SaveConfirmTimeoutSeconds = 20,
		-- In Studio the in-memory mock store is used unless this is true (needs published place + API access).
		UseLiveStoreInStudio = false,
		-- Starting values of a new profile.
		Start = {
			coins = 0,
			axeTier = 1, -- equipped axe, 1-6
			speedLevel = 0, -- purchased hauling/speed upgrades, 0-6 (D51)
		},
		MaxAxeTier = 6,
		MaxSpeedLevel = 6,
		MaxCoins = 9e15, -- D28
		MaxPlotExpansions = 10, -- Legacy profile-validation ceiling; D69 gameplay cap is Planting.MaxExpansion = 8
		MaxSpeedBoostTier = 8,
		MaxLuckBoostTier = 2,
		-- Version 1 values, used only to preserve old profile progression during migration.
		Legacy = {
			MaxStationTier = 5,
			MaxRunMultiplierLevel = 8,
			StationSPPerHaul = { 1, 2.5, 6, 15, 40 },
			RunMultiplierByLevel = { 1, 1.25, 1.5, 2, 2.5, 3, 4, 5, 6 },
		},
	},

	-- Approved ordinary-tree values from Master Guide v1.5 §§5.5-5.6 and Decisions D63, D78 and D80.
	Trees = {
		BaseHealth = 50,
		HealthMultiplierPerBiomeTier = 3,
		BaseIncomePerSecond = 1,
		IncomeMultiplierPerBiomeTier = 10,
		Rarities = {
			{ name = "Common", spawnWeight = 61, healthMultiplier = 1, incomeMultiplier = 1 },
			{ name = "Uncommon", spawnWeight = 25, healthMultiplier = 1.25, incomeMultiplier = 1.25 },
			{ name = "Rare", spawnWeight = 10, healthMultiplier = 1.5, incomeMultiplier = 1.75 },
			{ name = "Legendary", spawnWeight = 3, healthMultiplier = 2, incomeMultiplier = 2.5 },
			{ name = "Mythical", spawnWeight = 0.9, healthMultiplier = 3, incomeMultiplier = 3.5 },
			{ name = "Secret", spawnWeight = 0.1, healthMultiplier = 4, incomeMultiplier = 5 },
		},
		-- D78 supplies the complete ordinary species roster. Tree of Life is Colossal-only.
		SpeciesByBiome = {
			[1] = { Common = "Moss Oak", Uncommon = "Fernbark", Rare = "Dewbirch", Legendary = "Thorncrown Oak", Mythical = "Elderlight Yew", Secret = "The Worldroot" },
			[2] = { Common = "Cinder Maple", Uncommon = "Russet Elm", Rare = "Flameash", Legendary = "Copperflame Maple", Mythical = "Saffronveil Elm", Secret = "The Last Ember" },
			[3] = { Common = "Dune Palm", Uncommon = "Sandcedar", Rare = "Oasis Date", Legendary = "Sirocco Acacia", Mythical = "Sunspire Tamarisk", Secret = "The Sunken Sun" },
			[4] = { Common = "Quartz Pine", Uncommon = "Geode Spruce", Rare = "Prism Fir", Legendary = "Facetspire Pine", Mythical = "Starlattice Yew", Secret = "The Shattered Crown" },
			[5] = { Common = "Dusk Willow", Uncommon = "Moonpetal", Rare = "Whisperbark", Legendary = "Gloamthorn Willow", Mythical = "Eclipseveil Cypress", Secret = "Evernight" },
			[6] = { Common = "Halo Poplar", Uncommon = "Dawn Aspen", Rare = "Cloudbloom", Legendary = "Suncrest Laurel", Mythical = "Empyrean Cypress", Secret = "Icarus' Promise" },
		},
		-- Integer tickets from D63; each biome row totals 100,000.
		SpawnTicketsByBiome = {
			[1] = { Common = 61000, Uncommon = 25000, Rare = 10000, Legendary = 3000, Mythical = 900, Secret = 100 },
			[2] = { Common = 59942, Uncommon = 25303, Rare = 10425, Legendary = 3221, Mythical = 995, Secret = 114 },
			[3] = { Common = 58892, Uncommon = 25584, Rare = 10848, Legendary = 3450, Mythical = 1097, Secret = 129 },
			[4] = { Common = 57852, Uncommon = 25844, Rare = 11268, Legendary = 3685, Mythical = 1205, Secret = 146 },
			[5] = { Common = 56823, Uncommon = 26083, Rare = 11685, Legendary = 3926, Mythical = 1319, Secret = 164 },
			[6] = { Common = 55803, Uncommon = 26301, Rare = 12098, Legendary = 4174, Mythical = 1440, Secret = 184 },
		},
		-- D63 vacancy delay is approved. Keep the runtime gate off until map markers, safe
		-- candidate clearance, owner templates and the approved population cap are available.
		Spawn = {
			Enabled = false,
			PointTag = "TreeSpawnPoint",
			TemplateFolderName = "TreeTemplates",
			RespawnDelaySecondsByBiome = { 15, 15, 15, 15, 15, 15 },
			-- MaxAlivePerBiome stays absent; no approved numerical cap has been supplied.
		},
	},

	-- Approved free-placement planting values; reach remains OPEN and blocks live planting until configured.
	Planting = {
		TemplateFolderName = "PlantedTreeTemplates",
		BaseCapacity = 8, -- D69: eight starting tree capacities
		CapacityPerExpansion = 4, -- D69: each of eight upgrades adds four
		MaxExpansion = 8, -- D69: gameplay cap; schema still accepts legacy stored levels through 10
		-- D80 re-scaled expansion prices (Coins), indexed by upgrade 1-8.
		-- Data only: no purchase handler, transaction, UI or progression gate is wired here.
		ExpansionPrices = {
			19000,
			19000,
			580000,
			720000,
			12000000,
			170000000,
			2300000000,
			2600000000,
		},
		-- PlantReachStuds intentionally absent: no numeric planting reach was approved in Field 05.
		SizeRollsByLuck = {
			[1] = {
				{ name = "Small", multiplier = 1, weight = 80 },
				{ name = "Medium", multiplier = 1.5, weight = 15 },
				{ name = "Large", multiplier = 2.5, weight = 4.5 },
				{ name = "Gigantic", multiplier = 5, weight = 0.5 },
			},
			[2] = {
				{ name = "Small", multiplier = 1, weight = 66.7 },
				{ name = "Medium", multiplier = 1.5, weight = 25 },
				{ name = "Large", multiplier = 2.5, weight = 7.5 },
				{ name = "Gigantic", multiplier = 5, weight = 0.8 },
			},
		},
	},

	-- D94 additive ordinary mutation income matrix. Values are unchanged; stacking is additive.
	-- Celestial is reserved for Colossal and is not part of this ordinary mutation table.
	Mutations = {
		IncomeMultiplierByRarity = {
			Windborne = { Common = 1.5, Uncommon = 1.55, Rare = 1.6, Legendary = 1.65, Mythical = 1.7, Secret = 1.75 },
			Gilded = { Common = 2, Uncommon = 2.1, Rare = 2.2, Legendary = 2.3, Mythical = 2.4, Secret = 2.5 },
			Stormbark = { Common = 3, Uncommon = 3.2, Rare = 3.4, Legendary = 3.6, Mythical = 3.8, Secret = 4 },
			Crimson = { Common = 4, Uncommon = 4.3, Rare = 4.6, Legendary = 4.9, Mythical = 5.2, Secret = 5.5 },
			Notorious = { Common = 1.25, Uncommon = 1.3, Rare = 1.35, Legendary = 1.4, Mythical = 1.45, Secret = 1.5 },
			Mossbound = { Common = 1.1, Uncommon = 1.1, Rare = 1.1, Legendary = 1.1, Mythical = 1.1, Secret = 1.1 },
			Rootsong = { Common = 1.2, Uncommon = 1.2, Rare = 1.2, Legendary = 1.2, Mythical = 1.2, Secret = 1.2 },
			["Aurora Veil"] = { Common = 1.15, Uncommon = 1.15, Rare = 1.15, Legendary = 1.15, Mythical = 1.15, Secret = 1.15 },
			Stoneheart = { Common = 1.25, Uncommon = 1.25, Rare = 1.25, Legendary = 1.25, Mythical = 1.25, Secret = 1.25 },
			["Tempest Crown"] = { Common = 1.25, Uncommon = 1.25, Rare = 1.25, Legendary = 1.25, Mythical = 1.25, Secret = 1.25 },
			["Phoenix Ash"] = { Common = 1.25, Uncommon = 1.25, Rare = 1.25, Legendary = 1.25, Mythical = 1.25, Secret = 1.25 },
			["Starlit Bloom"] = { Common = 1.3, Uncommon = 1.3, Rare = 1.3, Legendary = 1.3, Mythical = 1.3, Secret = 1.3 },
			["Eclipse Mark"] = { Common = 1.25, Uncommon = 1.25, Rare = 1.25, Legendary = 1.25, Mythical = 1.25, Secret = 1.25 },
			Breathfire = { Common = 1.35, Uncommon = 1.35, Rare = 1.35, Legendary = 1.35, Mythical = 1.35, Secret = 1.35 },
		},
	},
	-- D45 approved totem economics. Spatial coverage radius/locations remain map-integration inputs.
	Totems = {
		MaxCopiesPerTier = 2,
		MaxTreesCoveredPerCopy = 6,
		IncomeBonusByTier = {
			[1] = 0.2,
			[2] = 0.3,
			[3] = 0.45,
			[4] = 0.6,
			[5] = 0.8,
			[6] = 1.0,
		},
		OfflineExtensionSecondsByTier = {
			[5] = 3600,
			[6] = 7200,
		},
		-- CoverageRadiusStuds deliberately absent; exact radii and anchors need repaired-map inspection.
	},

	Income = {
		BaseOfflineSeconds = 8 * 60 * 60,
		MaxOfflineSeconds = 10 * 60 * 60,
		TickIntervalSeconds = 1,
		MaxModifier = 40,
	},

	-- Latest owner clarification to stump lifetimes (2026-12-26); supersedes older Master Guide text.
	-- The modeler supplies the template Models and Attachment hierarchy; this Config creates no assets.
	Stumps = {
		UncarriedLifetimeSeconds = {
			Common = 60,
			Uncommon = 60,
			Rare = 60,
			Legendary = 30, -- explicit owner override recorded 2026-12-26
			Mythical = 20,
			Secret = 20,
			Valuable = 20, -- event/valuable category outside the ordinary rarity list
		},
		TemplateFolderName = "StumpTemplates",
		CarryPointAttachmentName = "StumpCarryPoint", -- supplied on the owner-approved character rig
		CarryAttachmentName = "CarryAttachment", -- supplied inside each stump template
		LobbyDeliveryZoneTag = "LobbyDeliveryZone",
		-- PickupDistanceStuds remains OPEN; pickup requests fail closed until approved.
	},

	-- Approved bat cadence, immunity and knockback baseline; attack geometry remains OPEN.
	-- D4/D65: one delivered stump converts to one Branch in three seconds.
	BranchConverter = {
		ConversionDurationSeconds = 3,
	},

	Bat = {
		AttackCooldownSeconds = 3,
		VictimImmunitySeconds = 3,
		ThiefImmunitySeconds = 2,
		KnockbackDistanceStuds = 35, -- 10 metres, approximately 35 studs (approved reference)
		RagdollDurationSeconds = 1, -- minimum approved duration
		ToolName = "Bat",
		BiomeCombatZoneTag = "BiomeCombatZone",
		LobbySafeZoneTag = "LobbySafeZone",
		EntranceStripSafeZoneTag = "EntranceStripSafeZone",
		-- BatRangeStuds and ConeHalfAngleDegrees remain OPEN; no guessed hit radius/cone.
	},

	-- Approved ordinary chopping values (Master Guide §§5.3, 7.3; D43 and D56).
	-- AxeRangeStuds is intentionally absent: no approved axe reach value is in the current design source.
	Chopping = {
		SwingCooldownSeconds = 0.6,
		AxeDamageBase = 10,
		AxeDamageTierMultiplier = 3,
		ContributionFraction = 0.10,
	},

	-- Current owner-delegated six-level progression. Level 0 is the free starting rate.
	Hauling = {
		HaulIntervalSeconds = 1,
		Levels = {
			{ priceCoins = 0, spPerHaul = 1, walkSpeedAtZeroSP = 16 },
			{ priceCoins = 36000000, spPerHaul = 2, walkSpeedAtZeroSP = 17 },
			{ priceCoins = 200000000, spPerHaul = 5, walkSpeedAtZeroSP = 18 },
			{ priceCoins = 900000000, spPerHaul = 12, walkSpeedAtZeroSP = 19 },
			{ priceCoins = 4000000000, spPerHaul = 30, walkSpeedAtZeroSP = 20 },
			{ priceCoins = 18000000000, spPerHaul = 80, walkSpeedAtZeroSP = 21 },
			{ priceCoins = 90000000000, spPerHaul = 240, walkSpeedAtZeroSP = 22 },
		},
	},

	-- One permanent record per PurchaseId, kept apart from player profiles so it is never trimmed.
	Receipts = {
		LedgerStoreName = "ChopATree_Dev_ReceiptLedger_v1",
		ClaimLeaseSeconds = 120,
		MaxPurchaseIdLength = 50,
		PlayerLockWaitSeconds = 25,
	},

	-- Master Guide section 6.1. productId 0 = not created yet; filled in before Phase 3.
	Products = {
		SPEED_2X = { type = "Speed", robux = 20, productId = 0, tier = 2 },
		SPEED_4X = { type = "Speed", robux = 50, productId = 0, tier = 4 },
		SPEED_6X = { type = "Speed", robux = 100, productId = 0, tier = 6 },
		SPEED_8X = { type = "Speed", robux = 200, productId = 0, tier = 8 },
		LUCK_2X = { type = "Luck", robux = 50, productId = 0, tier = 2 },
		-- Coin pack prices are decided; their grants use the active receipt-time formula in Master Guide §6.1.
		COINS_R50 = { type = "Coin", robux = 50, productId = 0 },
		COINS_R100 = { type = "Coin", robux = 100, productId = 0 },
		COINS_R300 = { type = "Coin", robux = 300, productId = 0 },
		COINS_R500 = { type = "Coin", robux = 500, productId = 0 },
		COINS_R1000 = { type = "Coin", robux = 1000, productId = 0 },
		-- Studio-only product used by the receipt tests. Never mapped on a live server.
		TEST = { type = "Test", robux = 0, productId = -1, testOnly = true },
	},

	-- Limit is 120 + 20 x CCU requests per minute: log aggregates, never ticks.
	Analytics = {
		WindowSeconds = 60,
		BaseBudget = 120,
		PerPlayerBudget = 20,
		CustomEvents = {
			-- Master Guide section 7.6: the 19 production event names.
			"TreeFelled", "StumpDropped", "StumpStolen", "StumpDelivered", "BatHit", "Flung",
			"SpectacleSpawned", "SpectacleFelled", "WeatherStruck", "WeatherPlanted",
			"SpecimenPlanted", "IndexTreeDiscovery", "IndexPetDiscovery", "ShopOpened",
			"ProductPrompted", "ProductGranted", "BoostActivated", "BoostExpired", "GoalClaimed",
		},
	},
}

return deepFreeze(Config)
```

## `ServerScriptService.Server.Main`

```luau
--!strict
-- Server entry point. Services start in this fixed order.
local server = script.Parent
require(server.Loader).boot({
	server.Net,
	server.PlotService,
	server.Data,
	server.BranchLuckService,
	server.SpecimenTransitionService,
	server.MutationService,
	server.WateringService,
	server.Analytics,
	server.ReceiptService,
	server.TreeService,
	server.ChopService,
	server.CarryService,
	server.BranchConverterService,
	server.BatService,
	server.IncomeService,
	server.PlantingService,
}, game:GetService("Players"))
```

## `ServerScriptService.Server.Phase0Tests`

```luau
--!strict
-- Phase 0 acceptance tests. Disabled by default.
-- Run: set Enabled = true, press Play, read Output for "[Phase0]", then set Enabled = false again.
-- Safe by construction: Studio only, mock store only, fake players and isolated test stores, no production keys.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local server = script.Parent
local tests = server.Tests
local TestKit = require(tests.TestKit)
local Config = require(ReplicatedStorage.Shared.Config)
local Data = require(server.Data)

assert(RunService:IsStudio(), "Phase0Tests run in Studio only")
assert(Config.Data.UseLiveStoreInStudio == false, "refusing to run: Config.Data.UseLiveStoreInStudio must be false")

-- Wait for Data.init() to select its store before touching any player profile.
local deadline = os.clock() + 10
while Data._test.getStore() == nil and os.clock() < deadline do
	task.wait(0.1)
end
assert(Data._test.getStore() ~= nil, "[Phase0] refusing to run: Data.init() did not finish")
assert(Data._test.storeIsMock(), "[Phase0] refusing to run: ProfileStore.Mock was not selected")

local ProfileStore = require(server.Packages.ProfileStore)
assert(
	ProfileStore.DataStoreState == "NoAccess",
	"[Phase0] refusing to run: the live ProfileStore DataStore path is not disabled"
)

local player = Players:GetPlayers()[1] or Players.PlayerAdded:Wait()
Data.waitFor(player)
task.wait(1) -- let every service finish init()

TestKit.module("Safety")
TestKit.check("STUDIO", "Data selected the in-memory ProfileStore mock", Data._test.storeIsMock())
TestKit.check("STUDIO", "ProfileStore live DataStore access is disabled for this candidate", ProfileStore.DataStoreState == "NoAccess")

local started = os.clock()
-- Context suites receive { player }; fixture suites receive the TestKit API.
for _, moduleName in ipairs({ "CoreTests", "NetTests", "DataTests", "AnalyticsTests", "ReceiptTests" }) do
	TestKit.module((moduleName:gsub("Tests$", "")))
	local ok, err = pcall(function() require(tests[moduleName])({ player = player }) end)
	if not ok then TestKit.check("STUDIO", "context suite ran to completion", false, tostring(err)) end
end
for _, moduleName in ipairs({
	"TreeServiceTests", "ChopServiceTests", "CarryServiceTests", "BatServiceTests",
	"IncomeServiceTests", "MutationServiceTests", "PlantingServiceTests", "PlantingRecoveryTests", "BranchLuckServiceTests", "WateringServiceTests", "BranchConverterServiceTests", "ProfileSchemaV3MigrationTests",
}) do
	TestKit.module((moduleName:gsub("Tests$", "")))
	local ok, err = pcall(function() require(tests[moduleName])(TestKit) end)
	if not ok then TestKit.check("STUDIO", "fixture suite ran to completion", false, tostring(err)) end
end

-- Dedicated P1-A4 security regression checks use the real Studio Player and Net seams.
TestKit.module("NetRateStrikePolicy")
local netOk, netResult = pcall(function()
	return require(tests.NetRateStrikePolicyTests)()
end)
if netOk then
	for _, item in ipairs(netResult.checks) do
		TestKit.check("STUDIO", item.name, item.passed)
	end
else
	TestKit.check("STUDIO", "P1-A4 rate-strike policy suite completed", false, tostring(netResult))
end

-- Suites that return their own result list, and the plot allocator.
for _, moduleName in ipairs({ "AnalyticsMockTests", "ReceiptLedgerTests" }) do
	TestKit.module((moduleName:gsub("Tests$", "")))
	local ok, result = pcall(function()
		return require(tests[moduleName])()
	end)
	if ok then
		for _, item in ipairs(result.checks) do
			TestKit.check("MOCK", item.name, item.passed, item.detail)
		end
	else
		TestKit.check("STUDIO", moduleName .. " ran to completion", false, tostring(result))
	end
end
local plotOk, plotErr = pcall(function()
	require(tests.PlotServiceTests)(TestKit)
end)
if not plotOk then
	TestKit.check("STUDIO", "PlotServiceTests ran to completion", false, tostring(plotErr))
end

print(("[Phase0] runtime %.1f s"):format(os.clock() - started))
TestKit.summary()
```

## `ServerScriptService.Server.BranchLuckService`

```luau
--!strict
-- D77/C60/D81 Branch Luck. The existing Data module remains the only profile writer.
local Data = require(script.Parent.Data)

local BranchLuckService = {}
local random = Random.new()
local MAX_ONLINE_SECONDS = 9 * 60 * 60
local MAX_OFFLINE_SECONDS = 8 * 60 * 60
local MAX_ACTIVE_MINUTES = 9 * 60
local sessions: { [any]: { [string]: { lastClock: number } } } = {}
local initialized = false
local clockProvider: () -> number = os.clock
local unixProvider: () -> number = os.time

local function finite(value: any): boolean
	return type(value) == "number" and value == value and value > -math.huge and value < math.huge
end

local function getSeedLuck(record: any): any?
	if type(record) ~= "table" or type(record.SeedLuck) ~= "table" then return nil end
	local luck = record.SeedLuck
	if not finite(luck.OnlineSeconds) or luck.OnlineSeconds < 0
		or not finite(luck.OfflineSecondsCredited) or luck.OfflineSecondsCredited < 0
		or luck.OfflineSecondsCredited > MAX_OFFLINE_SECONDS
		or not finite(luck.LastCheckpointAtUnix) or luck.LastCheckpointAtUnix < 0 then return nil end
	return luck
end

function BranchLuckService.getActiveEquivalentMinutes(onlineSeconds: number, offlineSeconds: number): number?
	if not finite(onlineSeconds) or onlineSeconds < 0 or not finite(offlineSeconds) or offlineSeconds < 0 then return nil end
	return math.min(MAX_ACTIVE_MINUTES, onlineSeconds / 60 + 0.30 * math.min(offlineSeconds, MAX_OFFLINE_SECONDS) / 60)
end

function BranchLuckService.calculateMultiplier(onlineSeconds: number, offlineSeconds: number): number?
	local minutes = BranchLuckService.getActiveEquivalentMinutes(onlineSeconds, offlineSeconds)
	if minutes == nil then return nil end
	return math.min(12.00, 1.10 + 10.90 * (1 - math.exp(-minutes / 150)))
end

function BranchLuckService.getEffectiveLuck(
	branchLuck: number,
	paidLuckActive: boolean,
	weatherLuck: number?,
	petLuck: number?,
	eventLuck: number?,
	_eventLuckSource: string?
): (number, string)
	-- D93: Branch Luck is the base. Every active external source contributes
	-- only its bonus above ×1.00; sources are added, never multiplied or compared.
	local branch = if finite(branchLuck) and branchLuck >= 1 then branchLuck else 1
	local externalBonus = 0
	local sources = { "BranchLuck" }

	if paidLuckActive then
		externalBonus += 1 -- approved paid Luck source is ×2.00
		table.insert(sources, "PaidLuck")
	end

	local function addSource(value: number?, label: string)
		if finite(value) and (value :: number) >= 1 then
			externalBonus += (value :: number) - 1
			if (value :: number) > 1 then table.insert(sources, label) end
		end
	end

	addSource(weatherLuck, "Weather")
	addSource(petLuck, "Pet")
	addSource(eventLuck, "Event")

	return branch * (1 + externalBonus), table.concat(sources, "+")
end

function BranchLuckService.getSizeWeights(luckValue: number): ({ any }?, number)
	if not finite(luckValue) or luckValue < 1 then return nil, 0 end
	local weights = {
		{ name = "Small", multiplier = 1, weight = 80 },
		{ name = "Medium", multiplier = 1.5, weight = 15 * luckValue },
		{ name = "Large", multiplier = 2.5, weight = 4.5 * luckValue },
		{ name = "Gigantic", multiplier = 5, weight = 0.5 * luckValue },
	}
	return weights, 80 + 20 * luckValue
end

function BranchLuckService.getSizeDefinition(sizeName: string): any?
	local multipliers = { Small = 1, Medium = 1.5, Large = 2.5, Gigantic = 5 }
	local multiplier = multipliers[sizeName]
	return if multiplier ~= nil then { name = sizeName, multiplier = multiplier } else nil
end

function BranchLuckService.rollSize(luckValue: number, rollValue: number?): (any?, string?)
	local weights, total = BranchLuckService.getSizeWeights(luckValue)
	if weights == nil then return nil, "effective size luck is invalid" end
	local roll = if rollValue == nil then random:NextNumber() * total else rollValue
	if not finite(roll) or roll < 0 or roll >= total then return nil, "server roll is outside the normalized distribution" end
	local cumulative = 0
	for _, entry in ipairs(weights) do
		cumulative += entry.weight
		if roll < cumulative then return { name = entry.name, multiplier = entry.multiplier }, nil end
	end
	return nil, "size distribution did not select a result"
end

-- Credits only the remaining part of the per-specimen 28,800 actual offline seconds.
-- The 0.30 factor is applied later by the formula, never to this stored value.
function BranchLuckService.applyOfflineCredit(record: any, nowUnix: number): number
	local luck = getSeedLuck(record)
	if luck == nil or not finite(nowUnix) or nowUnix < 0 then return 0 end
	local checkpoint = luck.LastCheckpointAtUnix
	if checkpoint <= 0 or nowUnix <= checkpoint then
		if checkpoint <= 0 then luck.LastCheckpointAtUnix = math.floor(nowUnix) end
		return 0
	end
	local remaining = math.max(0, MAX_OFFLINE_SECONDS - luck.OfflineSecondsCredited)
	local credited = math.floor(math.min(nowUnix - checkpoint, remaining))
	luck.OfflineSecondsCredited += credited
	luck.LastCheckpointAtUnix = math.floor(nowUnix)
	return credited
end

local function flushRecord(record: any, state: any, nowClock: number, nowUnix: number): number
	local luck = getSeedLuck(record)
	if luck == nil or not finite(nowClock) or not finite(nowUnix) then return 0 end
	local elapsed = math.max(0, nowClock - state.lastClock)
	local before = luck.OnlineSeconds
	luck.OnlineSeconds = math.min(MAX_ONLINE_SECONDS, before + elapsed)
	luck.LastCheckpointAtUnix = math.max(luck.LastCheckpointAtUnix, math.floor(nowUnix))
	state.lastClock = nowClock
	return luck.OnlineSeconds - before
end

local function initializeProfile(player: any, profile: any)
	local byId = {}
	local nowUnix, nowClock = unixProvider(), clockProvider()
	if type(profile) == "table" and type(profile.plot) == "table" and type(profile.plot.planted) == "table" then
		for _, record in ipairs(profile.plot.planted) do
			if type(record) == "table" and record.Stage == "PrePlanted" and type(record.id) == "string" then
				if getSeedLuck(record) ~= nil then
					BranchLuckService.applyOfflineCredit(record, nowUnix)
					byId[record.id] = { lastClock = nowClock }
				end
			end
		end
	end
	sessions[player] = byId
end

local function checkpointProfile(player: any, profile: any)
	local byId = sessions[player]
	if byId == nil then return end
	local records = {}
	if type(profile) == "table" and type(profile.plot) == "table" and type(profile.plot.planted) == "table" then
		for _, record in ipairs(profile.plot.planted) do
			if type(record) == "table" and type(record.id) == "string" then records[record.id] = record end
		end
	end
	local nowClock, nowUnix = clockProvider(), unixProvider()
	for id, state in pairs(byId) do
		local record = records[id]
		if record ~= nil and record.Stage == "PrePlanted" then
			flushRecord(record, state, nowClock, nowUnix)
		else
			byId[id] = nil
		end
	end
end

function BranchLuckService.registerPlacedRecord(player: any, record: any): boolean
	if type(record) ~= "table" or record.Stage ~= "PrePlanted" or type(record.id) ~= "string" or getSeedLuck(record) == nil then
		return false
	end
	local byId = sessions[player]
	if byId == nil then byId = {}; sessions[player] = byId end
	byId[record.id] = { lastClock = clockProvider() }
	return true
end

function BranchLuckService.getCurrentLuck(player: any, record: any): number?
	local luck = getSeedLuck(record)
	if luck == nil then return nil end
	local onlineSeconds = luck.OnlineSeconds
	local state = sessions[player] and sessions[player][record.id]
	if state ~= nil and record.Stage == "PrePlanted" then
		onlineSeconds = math.min(MAX_ONLINE_SECONDS, onlineSeconds + math.max(0, clockProvider() - state.lastClock))
	end
	return BranchLuckService.calculateMultiplier(onlineSeconds, luck.OfflineSecondsCredited)
end

-- Called immediately before Watering. Stops the online clock and returns its full-precision result.
function BranchLuckService.checkpointRecord(player: any, record: any): number?
	local luck = getSeedLuck(record)
	if luck == nil or record.Stage ~= "PrePlanted" then return nil end
	local byId = sessions[player]
	local state = byId and byId[record.id]
	if state ~= nil then
		flushRecord(record, state, clockProvider(), unixProvider())
		byId[record.id] = nil
	else
		luck.LastCheckpointAtUnix = math.max(luck.LastCheckpointAtUnix, math.floor(unixProvider()))
	end
	return BranchLuckService.calculateMultiplier(luck.OnlineSeconds, luck.OfflineSecondsCredited)
end

function BranchLuckService.init()
	if initialized then return end
	initialized = true
	local registered = Data.registerProfileLifecycle({
		onReady = initializeProfile,
		beforeSave = checkpointProfile,
		onSessionEnd = function(player: any) sessions[player] = nil end,
	})
	if not registered then
		initialized = false
		error("[BranchLuckService] could not register profile lifecycle hooks")
	end
end

BranchLuckService._test = {
	flushRecord = flushRecord,
	initializeProfile = initializeProfile,
	checkpointProfile = checkpointProfile,
	setClockProvider = function(fn: () -> number) clockProvider = fn end,
	setUnixProvider = function(fn: () -> number) unixProvider = fn end,
	reset = function()
		table.clear(sessions)
		clockProvider = os.clock
		unixProvider = os.time
		initialized = false
	end,
}

return BranchLuckService
```

## `ServerScriptService.Server.IncomeService`

```luau
--!strict
-- Server-authoritative passive tree income and offline credit.
-- This service is the only gameplay owner of passive-income accrual; Data remains the only profile/DataStore owner.
-- No per-frame work and no DataStore write per tick. ProfileStore's existing autosave persists profile mutations.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Data = require(script.Parent.Data)

local IncomeService = {}

local started = false
local running = false
local clock: () -> number = os.time
local dataProvider: (player: any) -> any? = function(player: Player)
	return Data.get(player)
end
local totemBonusProvider: (player: any, plantedRecord: any, profile: any) -> number = function()
	-- No totem radius/anchor integration exists yet. Do not grant a bonus from ownership alone.
	return 0
end

local connections: { RBXScriptConnection } = {}
local warnedInvalidMutation: { [string]: boolean } = {}

local function isFinite(value: any): boolean
	return type(value) == "number"
		and value == value
		and value > -math.huge
		and value < math.huge
end

local function getRarityDefinition(rarityName: string): any?
	for _, entry in ipairs(Config.Trees.Rarities) do
		if entry.name == rarityName then
			return entry
		end
	end
	return nil
end

local SIZE_INCOME_MULTIPLIER = {
	Small = 1.00,
	Medium = 1.50,
	Large = 2.50,
	Gigantic = 5.00,
}

local function getSizeMultiplier(sizeName: string): number?
	return SIZE_INCOME_MULTIPLIER[sizeName]
end

local function getHighestOwnedAxeTier(profile: any): number
	local highest = 0
	if type(profile.ownedAxes) == "table" then
		for key, owned in pairs(profile.ownedAxes) do
			local tier = if type(key) == "string" then tonumber(key) else nil
			if owned == true
				and tier ~= nil
				and tier % 1 == 0
				and tier >= 1
				and tier <= Config.Data.MaxAxeTier then
				highest = math.max(highest, tier)
			end
		end
	end
	return highest
end

local function getUniqueMutationNames(mutations: any): { string }?
	if mutations == nil then
		return {}
	end
	if type(mutations) ~= "table" then
		return nil
	end

	local unique: { string } = {}
	local seen: { [string]: boolean } = {}
	for _, item in ipairs(mutations) do
		local name = if type(item) == "string" then item elseif type(item) == "table" then item.name else nil
		if type(name) ~= "string" or name == "" then
			return nil
		end
		if not seen[name] then
			if Config.Mutations.IncomeMultiplierByRarity[name] == nil then
				if not warnedInvalidMutation[name] then
					warnedInvalidMutation[name] = true
					warn("[IncomeService] ignoring planted data with unknown ordinary mutation: " .. name)
				end
				return nil
			end
			seen[name] = true
			table.insert(unique, name)
		end
	end
	return unique
end

local function getMutationFactor(rarityName: string, mutations: { string }): number?
	-- D94: each distinct mutation contributes only its bonus above ×1.00.
	local factor = 1
	for _, mutationName in ipairs(mutations) do
		local matrix = Config.Mutations.IncomeMultiplierByRarity[mutationName]
		local multiplier = matrix and matrix[rarityName]
		if not isFinite(multiplier) or multiplier < 1 then
			return nil
		end
		factor += multiplier - 1
	end
	return factor
end

function IncomeService.calculateTreeIncome(
	plantedRecord: any,
	highestOwnedAxeTier: number,
	totemBonus: number?
): ({ incomePerSecond: number, payingTier: number, effectiveModifier: number }?)
	if type(plantedRecord) ~= "table" then
		return nil
	end

	local treeTier = plantedRecord.biomeTier
	local rarityName = plantedRecord.rarity
	local sizeName = plantedRecord.size
	if not isFinite(treeTier)
		or treeTier % 1 ~= 0
		or treeTier < 1
		or treeTier > #Config.World.Biomes
		or type(rarityName) ~= "string"
		or type(sizeName) ~= "string"
	then
		return nil
	end

	local rarity = getRarityDefinition(rarityName)
	local sizeMultiplier = getSizeMultiplier(sizeName)
	if rarity == nil or sizeMultiplier == nil then
		return nil
	end

	local payingTier = math.min(treeTier, highestOwnedAxeTier)
	if payingTier < 1 then
		return nil
	end

	local uniqueMutations = getUniqueMutationNames(plantedRecord.mutations)
	if uniqueMutations == nil then
		return nil
	end
	local mutationFactor = getMutationFactor(rarityName, uniqueMutations)
	if mutationFactor == nil then
		return nil
	end

	local applicableTotemBonus = totemBonus or 0
	if not isFinite(applicableTotemBonus) or applicableTotemBonus < 0 then
		applicableTotemBonus = 0
	end

	local tierBaseRate = Config.Trees.BaseIncomePerSecond
		* (Config.Trees.IncomeMultiplierPerBiomeTier ^ (payingTier - 1))
	local rawModifier = rarity.incomeMultiplier
		* sizeMultiplier
		* mutationFactor
		* (1 + applicableTotemBonus)
	local effectiveModifier = math.min(Config.Income.MaxModifier, rawModifier)
	return {
		incomePerSecond = tierBaseRate * effectiveModifier,
		payingTier = payingTier,
		effectiveModifier = effectiveModifier,
	}
end

local function getTotemCount(totems: any, tier: number): number
	if type(totems) ~= "table" then
		return 0
	end
	local value = totems[tostring(tier)]
	if value == true then
		return 1
	end
	if isFinite(value) and value % 1 == 0 then
		return math.clamp(value, 0, Config.Totems.MaxCopiesPerTier)
	end
	if type(value) == "table" then
		local count = 0
		for _, entry in pairs(value) do
			if entry == true or type(entry) == "table" then
				count += 1
			end
		end
		return math.clamp(count, 0, Config.Totems.MaxCopiesPerTier)
	end
	return 0
end

function IncomeService.getOfflineWindowSeconds(profile: any): number
	local extension = 0
	local totems = if type(profile) == "table" and type(profile.plot) == "table"
		then profile.plot.totems
		else nil

	for tier, extraSeconds in pairs(Config.Totems.OfflineExtensionSecondsByTier) do
		if getTotemCount(totems, tier) > 0 then
			extension = math.max(extension, extraSeconds)
		end
	end

	return math.min(
		Config.Income.MaxOfflineSeconds,
		Config.Income.BaseOfflineSeconds + extension
	)
end

function IncomeService.calculatePlotIncome(profile: any, player: any?): (number, { [string]: number })
	if type(profile) ~= "table"
		or type(profile.plot) ~= "table"
		or type(profile.plot.planted) ~= "table"
	then
		return 0, {}
	end

	local highestAxeTier = getHighestOwnedAxeTier(profile)
	local totalRate = 0
	local perTree: { [string]: number } = {}

	for _, plantedRecord in ipairs(profile.plot.planted) do
		-- D77: only committed Growing specimens generate passive income.
		if type(plantedRecord) == "table" and plantedRecord.Stage == "Growing" and plantedRecord.GrowingCommitPending ~= true then
			local totemBonus = 0
			if player ~= nil then
				local ok, provided = pcall(totemBonusProvider, player, plantedRecord, profile)
				if ok and isFinite(provided) and provided >= 0 then totemBonus = provided end
			end
			local result = IncomeService.calculateTreeIncome(plantedRecord, highestAxeTier, totemBonus)
			if result ~= nil then
				totalRate += result.incomePerSecond
				if type(plantedRecord.id) == "string" then perTree[plantedRecord.id] = result.incomePerSecond end
			end
		end
	end

	return totalRate, perTree
end

local function updateIncomeAttribute(player: any, rate: number)
	if typeof(player) == "Instance" and player:IsA("Player") then
		player:SetAttribute("PassiveIncomePerSecond", rate)
	end
end

local function addElapsedIncome(profile: any, elapsedSeconds: number, rate: number)
	if elapsedSeconds <= 0 or rate <= 0 then
		return 0
	end
	local currentCoins = profile.coins
	if not isFinite(currentCoins) or currentCoins < 0 then
		return 0
	end
	if currentCoins >= Config.Data.MaxCoins then
		profile.coins = Config.Data.MaxCoins
		if type(profile.stats) == "table" then
			profile.stats.passiveIncomeRemainder = 0
		end
		return 0
	end

	local remainder = if type(profile.stats) == "table"
		and isFinite(profile.stats.passiveIncomeRemainder)
		and profile.stats.passiveIncomeRemainder >= 0
		and profile.stats.passiveIncomeRemainder < 1
		then profile.stats.passiveIncomeRemainder
		else 0

	local exactIncome = rate * elapsedSeconds + remainder
	if not isFinite(exactIncome) or exactIncome <= 0 then
		return 0
	end
	local wholeCoins = math.floor(exactIncome)
	local available = Config.Data.MaxCoins - currentCoins
	local credited = math.min(wholeCoins, available)
	profile.coins = math.min(Config.Data.MaxCoins, currentCoins + credited)

	if type(profile.stats) == "table" then
		profile.stats.passiveIncomeRemainder = if profile.coins >= Config.Data.MaxCoins
			then 0
			else exactIncome - wholeCoins
	end
	return credited
end

local function creditPlayer(player: any, now: number, applyOfflineCap: boolean): number
	local profile = dataProvider(player)
	if type(profile) ~= "table" or not isFinite(profile.lastCreditedAt) then
		return 0
	end

	local lastCreditedAt = profile.lastCreditedAt
	if lastCreditedAt <= 0 then
		profile.lastCreditedAt = now
		local rate = IncomeService.calculatePlotIncome(profile, player)
		updateIncomeAttribute(player, rate)
		return 0
	end

	if now <= lastCreditedAt then
		local rate = IncomeService.calculatePlotIncome(profile, player)
		updateIncomeAttribute(player, rate)
		return 0
	end

	local elapsed = now - lastCreditedAt
	if applyOfflineCap then
		elapsed = math.min(elapsed, IncomeService.getOfflineWindowSeconds(profile))
	end

	local rate = IncomeService.calculatePlotIncome(profile, player)
	local credited = addElapsedIncome(profile, elapsed, rate)
	profile.lastCreditedAt = now
	updateIncomeAttribute(player, rate)
	return credited
end

function IncomeService.getRate(player: Player): number
	local profile = dataProvider(player)
	local rate = IncomeService.calculatePlotIncome(profile, player)
	return rate
end

function IncomeService.recompute(player: Player): number
	local rate = IncomeService.getRate(player)
	updateIncomeAttribute(player, rate)
	return rate
end

-- Credits the elapsed interval under the old plot state before a plant/remove mutation.
function IncomeService.creditNow(player: Player): number
	return creditPlayer(player, clock(), false)
end

local function preparePlayer(player: Player)
	local profile = dataProvider(player)
	if profile == nil then
		task.spawn(function()
			if player.Parent == Players then
				Data.waitFor(player)
			end
			if player.Parent == Players then
				creditPlayer(player, clock(), true)
			end
		end)
	else
		creditPlayer(player, clock(), true)
	end
end

local function scheduledTick()
	if not running then
		return
	end
	local now = clock()
	for _, player in ipairs(Players:GetPlayers()) do
		creditPlayer(player, now, false)
	end
	task.delay(Config.Income.TickIntervalSeconds, scheduledTick)
end

function IncomeService.init()
	if started then
		return
	end
	started = true

	table.insert(connections, Players.PlayerAdded:Connect(preparePlayer))
	table.insert(connections, Players.PlayerRemoving:Connect(function(player)
		creditPlayer(player, clock(), false)
	end))
	for _, player in ipairs(Players:GetPlayers()) do
		task.spawn(preparePlayer, player)
	end
end

function IncomeService.start()
	if running then
		return
	end
	running = true
	task.delay(Config.Income.TickIntervalSeconds, scheduledTick)
end

function IncomeService.stop()
	running = false
end

IncomeService._test = {
	getHighestOwnedAxeTier = getHighestOwnedAxeTier,
	getUniqueMutationNames = getUniqueMutationNames,
	getMutationFactor = getMutationFactor,
	getTotemCount = getTotemCount,
	addElapsedIncome = addElapsedIncome,
	creditPlayer = creditPlayer,
	setClock = function(provider: () -> number)
		clock = provider
	end,
	setDataProvider = function(provider: (player: any) -> any?)
		dataProvider = provider
	end,
	setTotemBonusProvider = function(provider: (player: any, plantedRecord: any, profile: any) -> number)
		totemBonusProvider = provider
	end,
	reset = function()
		clock = os.time
		dataProvider = function(player: Player)
			return Data.get(player)
		end
		totemBonusProvider = function()
			return 0
		end
		table.clear(warnedInvalidMutation)
		running = false
	end,
	teardown = function()
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
		table.clear(connections)
		started = false
		running = false
	end,
}

return IncomeService
```

## `ServerScriptService.Server.WateringService`

```luau
--!strict
-- D77/C58-C60 server-side Watering transaction.
-- Missing Pot asset adapter and approved reach intentionally fail closed.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(script.Parent.Net)
local Data = require(script.Parent.Data)
local PlotService = require(script.Parent.PlotService)
local BranchLuckService = require(script.Parent.BranchLuckService)
local IncomeService = require(script.Parent.IncomeService)
local SpecimenTransitionService = require(script.Parent.SpecimenTransitionService)

local WateringService = {}
local busy: { [Player]: { [string]: boolean } } = {}
local retries: { [Player]: { [string]: number } } = {}
local growthTimers: { [Player]: { [string]: boolean } } = {}
local presented: { [Player]: { [string]: boolean } } = {}
local connections: { RBXScriptConnection } = {}
local started = false

local dataProvider: (player: any) -> any? = function(player: Player) return Data.get(player) end
local saveProvider: (player: any, check: (saved: any) -> boolean) -> boolean =
	function(player: Player, check) return Data.saveConfirmed(player, check) end
local plotProvider = {
	getPlotId = function(player: any) return PlotService.getPlotId(player) end,
	isOwner = function(player: any, id: string) return PlotService.isOwner(player, id) end,
	getPlotModel = function(player: any) return PlotService.getPlotModel(player) end,
}
local potValidator: (player: any) -> boolean = function() return false end
local reachOverride: number? = nil
local modelProvider: (id: string) -> Model? = function(id: string)
	local folder = Workspace:FindFirstChild("PlantedTrees")
	if folder == nil or not folder:IsA("Folder") then return nil end
	for _, child in ipairs(folder:GetChildren()) do
		if child:IsA("Model") and child:GetAttribute("PlantedSpecimenId") == id then return child end
	end
	return nil
end
local luckProvider: (player: any, profile: any, record: any) -> any = function() return {} end
local timeProvider: () -> number = os.time
local delayProvider: (number, () -> ()) -> () = function(seconds, callback) task.delay(seconds, callback) end
local rollProvider: (luck: number) -> any? = function(luck: number) return BranchLuckService.rollSize(luck) end

local function finite(value: any): boolean
	return type(value) == "number" and value == value and value > -math.huge and value < math.huge
end

local function whole(value: any, minimum: number, maximum: number): boolean
	return finite(value) and value % 1 == 0 and value >= minimum and value <= maximum
end

local function findRecord(profile: any, id: string): any?
	if type(profile) ~= "table" or type(profile.plot) ~= "table" or type(profile.plot.planted) ~= "table" then return nil end
	for _, record in ipairs(profile.plot.planted) do
		if type(record) == "table" and record.id == id then return record end
	end
	return nil
end

local function getCharacterRoot(player: any): BasePart?
	local character = player.Character
	if typeof(character) ~= "Instance" or not character:IsA("Model") then return nil end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if humanoid == nil or not humanoid:IsA("Humanoid") or humanoid.Health <= 0 then return nil end
	if root == nil or not root:IsA("BasePart") then return nil end
	return root
end

local function getReach(): number?
	if reachOverride ~= nil then return if finite(reachOverride) and reachOverride > 0 then reachOverride else nil end
	local watering = (Config :: any).Watering
	local value = if type(watering) == "table" then watering.WaterReachStuds else nil
	if not finite(value) or value <= 0 then return nil end
	return value
end

local function hasPaidLuck(profile: any): boolean
	local boost = profile.luckBoost
	return type(boost) == "table"
		and whole(boost.tier, 0, Config.Data.MaxLuckBoostTier)
		and boost.tier >= 2
		and finite(boost.remaining)
		and boost.remaining > 0
end

local function busyFor(player: Player, id: string): boolean
	local ids = busy[player]
	return ids ~= nil and ids[id] == true
end

local function setBusy(player: Player, id: string, value: boolean)
	local ids = busy[player]
	if ids == nil then
		if not value then return end
		ids = {}
		busy[player] = ids
	end
	ids[id] = if value then true else nil
	if next(ids) == nil then busy[player] = nil end
end

local function validateTarget(player: any, record: any, id: string): (Model?, string?)
	local plotId = plotProvider.getPlotId(player)
	if type(plotId) ~= "string" or plotId == "" or not plotProvider.isOwner(player, plotId) then
		return nil, "plot ownership is invalid"
	end
	if record.plotId ~= plotId then return nil, "specimen is not in the owned plot" end
	local plotModel = plotProvider.getPlotModel(player)
	if typeof(plotModel) ~= "Instance" or not plotModel:IsA("Model") or not plotModel:IsDescendantOf(Workspace) then
		return nil, "owned plot model is unavailable"
	end
	local modelOk, model = pcall(modelProvider, id)
	if not modelOk or model == nil or not model:IsA("Model") or not model:IsDescendantOf(Workspace) then
		return nil, "Branch model is unavailable"
	end
	if model:GetAttribute("PlantedSpecimenId") ~= id
		or model:GetAttribute("OwnerUserId") ~= player.UserId
		or model:GetAttribute("PlotId") ~= plotId
		or model:GetAttribute("PrePlantedBranch") ~= true then
		return nil, "Branch identity or ownership does not match"
	end
	local root = getCharacterRoot(player)
	if root == nil then return nil, "character is not alive or ready" end
	local reach = getReach()
	if reach == nil then return nil, "approved Watering reach is not configured" end
	if (root.Position - model:GetPivot().Position).Magnitude > reach then return nil, "Branch is outside Watering reach" end
	return model, nil
end

local function savedRecord(saved: any, id: string): any?
	return findRecord(saved, id)
end

local function sameMutationSet(left: any, right: any): boolean
	if left == nil then left = {} end
	if right == nil then right = {} end
	if type(left) ~= "table" or type(right) ~= "table" or #left ~= #right then return false end
	local counts: { [string]: number } = {}
	for _, name in ipairs(left) do
		if type(name) ~= "string" or name == "" then return false end
		counts[name] = (counts[name] or 0) + 1
	end
	for _, name in ipairs(right) do
		if type(name) ~= "string" or name == "" or counts[name] == nil then return false end
		counts[name] -= 1
		if counts[name] < 0 then return false end
	end
	for _, count in pairs(counts) do if count ~= 0 then return false end end
	return true
end

local function wateringSaveMatches(saved: any, id: string, expected: any): boolean
	local record = savedRecord(saved, id)
	if record == nil or record.Stage ~= "Watering" or type(record.Watering) ~= "table" then return false end
	return record.Watering.AcceptedAtUnix == expected.AcceptedAtUnix
		and record.Watering.LockedLuckValue == expected.LockedLuckValue
		and record.Watering.LockedLuckSource == expected.LockedLuckSource
		and record.Watering.RolledSize == expected.RolledSize
		and sameMutationSet(record.mutations, expected.mutations)
end

local function growingSaveMatches(saved: any, id: string, expected: any): boolean
	local record = savedRecord(saved, id)
	if record == nil or record.Stage ~= "Growing" or record.GrowingCommitPending ~= true
		or record.size ~= expected.size
		or record.sizeMultiplier ~= expected.sizeMultiplier
		or record.GrowingStartedAtUnix ~= expected.GrowingStartedAtUnix
		or type(record.Watering) ~= "table"
		or record.Watering.RolledSize ~= expected.size then
		return false
	end
	if expected.treeIndexSpeciesName ~= nil then
		local index = type(saved.treeIndex) == "table" and saved.treeIndex[expected.treeIndexSpeciesName] or nil
		local wanted = expected.treeIndexEntry
		if type(index) ~= "table" or type(wanted) ~= "table"
			or index.firstUnlockedAt ~= wanted.firstUnlockedAt
			or index.rarity ~= wanted.rarity
			or index.baseIncomeMultiplier ~= wanted.baseIncomeMultiplier then
			return false
		end
	end
	return true
end

local function retryDelay(player: Player, id: string): number
	local byId = retries[player]
	if byId == nil then byId = {}; retries[player] = byId end
	local attempt = (byId[id] or 0) + 1
	byId[id] = attempt
	return math.min(60, 2 ^ math.min(attempt, 6))
end

local function sendCommitted(player: Player, id: string, watering: any)
	local byId = presented[player]
	if byId == nil then byId = {}; presented[player] = byId end
	if byId[id] then return end
	byId[id] = true
	if started and typeof(player) == "Instance" and player:IsA("Player") then
		Net.send("WateringCommitted", player, id, watering.RolledSize, watering.LockedLuckValue, watering.LockedLuckSource)
	end
end

local function scheduleGrowing(player: Player, id: string)
	local byId = growthTimers[player]
	if byId == nil then byId = {}; growthTimers[player] = byId end
	if byId[id] then return end
	byId[id] = true
	delayProvider(4.4, function()
		local current = growthTimers[player]
		if current ~= nil then
			current[id] = nil
			if next(current) == nil then growthTimers[player] = nil end
		end
		WateringService.completeGrowing(player, id)
	end)
end

local function persistWatering(player: Player, id: string, record: any): boolean
	if record.Stage ~= "Watering" or type(record.Watering) ~= "table" then return false end
	local watering = record.Watering
	local expected = {
		AcceptedAtUnix = watering.AcceptedAtUnix,
		LockedLuckValue = watering.LockedLuckValue,
		LockedLuckSource = watering.LockedLuckSource,
		RolledSize = watering.RolledSize,
		mutations = if type(record.mutations) == "table" then table.clone(record.mutations) else {},
	}
	local ok, confirmed = pcall(saveProvider, player, function(saved: any)
		return wateringSaveMatches(saved, id, expected)
	end)
	if ok and confirmed then
		local byId = retries[player]
		if byId ~= nil then byId[id] = nil end
		sendCommitted(player, id, watering)
		scheduleGrowing(player, id)
		return true
	end
	-- Keep the committed result locked in memory; retry the same roll, never reroll.
	delayProvider(retryDelay(player, id), function()
		if Data.get(player) ~= nil then WateringService.retryWateringCommit(player, id) end
	end)
	return false
end

function WateringService.water(player: any, id: string, allowTestPlayer: boolean?): (boolean, string, any?)
	if not allowTestPlayer and (typeof(player) ~= "Instance" or not player:IsA("Player")) then
		return false, "invalid sender", nil
	end
	if player.Parent ~= Players then return false, "sender has left", nil end
	if type(id) ~= "string" or id == "" or #id > 100 then return false, "invalid specimen identity", nil end
	if busyFor(player, id) then return false, "Watering request already in progress", nil end

	local profile = dataProvider(player)
	if type(profile) ~= "table" or type(profile.plot) ~= "table" or type(profile.plot.planted) ~= "table" then
		return false, "profile is not ready", nil
	end
	local record = findRecord(profile, id)
	if record == nil then return false, "specimen is not planted", nil end
	if record.Stage == "Growing" then return false, "specimen is already Growing", nil end
	if record.Stage == "Watering" then
		-- Idempotent retry of an already locked result does not require another Pot interaction.
		setBusy(player, id, true)
		local confirmed = persistWatering(player, id, record)
		setBusy(player, id, false)
		return confirmed, if confirmed then "watering committed" else "watering locked pending save", record.Watering
	end
	if record.Stage ~= "PrePlanted" then return false, "specimen is not PrePlanted", nil end
	local potOk, potEquipped = pcall(potValidator, player)
	if profile.wateringPot ~= true or not potOk or potEquipped ~= true then
		return false, "Watering Pot is not equipped", nil
	end
	local model, reason = validateTarget(player, record, id)
	if model == nil then return false, reason or "target invalid", nil end

	-- D95: mutation commits and Watering share one non-yielding specimen transition lock.
	if not SpecimenTransitionService.acquire(player, id) then
		return false, "specimen mutation or another transition is in progress", nil
	end
	setBusy(player, id, true)
	local luckOk, branchLuck = pcall(BranchLuckService.checkpointRecord, player, record)
	if not luckOk or branchLuck == nil then
		setBusy(player, id, false)
		SpecimenTransitionService.release(player, id)
		pcall(BranchLuckService.registerPlacedRecord, player, record)
		return false, "Branch Luck checkpoint failed", nil
	end

	local external = {}
	local providerOk, providerResult = pcall(luckProvider, player, profile, record)
	if providerOk and type(providerResult) == "table" then external = providerResult end
	local effectiveLuck, source = BranchLuckService.getEffectiveLuck(
		branchLuck,
		hasPaidLuck(profile),
		external.weatherLuck,
		external.petLuck,
		external.eventLuck,
		external.eventSource
	)
	if not finite(effectiveLuck) or effectiveLuck < 1 or type(source) ~= "string" or source == "" or #source > 40 then
		setBusy(player, id, false)
		SpecimenTransitionService.release(player, id)
		pcall(BranchLuckService.registerPlacedRecord, player, record)
		return false, "effective Watering Luck is invalid", nil
	end

	local rollOk, rolled, rollError = pcall(rollProvider, effectiveLuck)
	local definition = if rollOk and type(rolled) == "table" and type(rolled.name) == "string" then BranchLuckService.getSizeDefinition(rolled.name) else nil
	if definition == nil or not finite(rolled.multiplier) or definition.multiplier ~= rolled.multiplier then
		setBusy(player, id, false)
		SpecimenTransitionService.release(player, id)
		pcall(BranchLuckService.registerPlacedRecord, player, record)
		return false, if rollOk then (rollError or "server size roll failed") else "server size roll failed safely", nil
	end
	local timeOk, timeValue = pcall(timeProvider)
	local acceptedAt = if timeOk and finite(timeValue) then math.floor(timeValue) else -1
	if not whole(acceptedAt, 0, math.huge) then
		setBusy(player, id, false)
		SpecimenTransitionService.release(player, id)
		pcall(BranchLuckService.registerPlacedRecord, player, record)
		return false, "server clock is invalid", nil
	end

	-- Mutation eligibility closes before the one server roll is durably confirmed.
	record.Stage = "Watering"
	record.Watering = {
		AcceptedAtUnix = acceptedAt,
		LockedLuckValue = effectiveLuck,
		LockedLuckSource = source,
		RolledSize = definition.name,
	}
	local saveOk, confirmed = pcall(persistWatering, player, id, record)
	setBusy(player, id, false)
	SpecimenTransitionService.release(player, id)
	if not saveOk then
		return false, "watering locked pending save", record.Watering
	end
	return confirmed, if confirmed then "watering committed" else "watering locked pending save", record.Watering
end

function WateringService.retryWateringCommit(player: Player, id: string): boolean
	if busyFor(player, id) then return false end
	local record = findRecord(dataProvider(player), id)
	if record == nil or record.Stage ~= "Watering" then return false end
	setBusy(player, id, true)
	local confirmed = persistWatering(player, id, record)
	setBusy(player, id, false)
	return confirmed
end

function WateringService.completeGrowing(player: Player, id: string): boolean
	if busyFor(player, id) then return false end
	local profile = dataProvider(player)
	local record = findRecord(profile, id)
	if record == nil then return false end
	if record.Stage == "Growing" and record.GrowingCommitPending ~= true then return true end
	if record.Stage ~= "Watering" and not (record.Stage == "Growing" and record.GrowingCommitPending == true) then return false end
	setBusy(player, id, true)
	local definition = BranchLuckService.getSizeDefinition(record.Watering and record.Watering.RolledSize)
	if definition == nil then setBusy(player, id, false); return false end
	if record.Stage == "Watering" then
		local creditOk = pcall(IncomeService.creditNow, player)
		if not creditOk then setBusy(player, id, false); return false end
		record.Stage = "Growing"
		record.size = definition.name
		record.sizeMultiplier = definition.multiplier
		record.GrowingStartedAtUnix = math.floor(timeProvider())
		record.GrowingCommitPending = true
	end
	-- D92: only the original qualifying returner earns a species discovery.
	-- Save it in the same confirmed Growing transition; never overwrite first discovery.
	local treeIndexSpeciesName: string? = nil
	local treeIndexEntry: any = nil
	if record.qualifyingReturnerUserId == player.UserId
		and type(profile) == "table"
		and type(profile.treeIndex) == "table"
		and type(record.speciesName) == "string"
		and record.speciesName ~= "" then
		local existingEntry = profile.treeIndex[record.speciesName]
		if type(existingEntry) == "table"
			and whole(existingEntry.firstUnlockedAt, 0, math.huge)
			and type(existingEntry.rarity) == "string"
			and finite(existingEntry.baseIncomeMultiplier)
			and existingEntry.baseIncomeMultiplier > 0 then
			-- Reconfirm the original first-discovery entry on an uncertain save retry.
			treeIndexSpeciesName = record.speciesName
			treeIndexEntry = {
				firstUnlockedAt = existingEntry.firstUnlockedAt,
				rarity = existingEntry.rarity,
				baseIncomeMultiplier = existingEntry.baseIncomeMultiplier,
			}
		elseif existingEntry == nil then
			local baseIncomeMultiplier: number? = nil
			for _, rarityDefinition in ipairs(Config.Trees.Rarities) do
				if rarityDefinition.name == record.rarity then
					baseIncomeMultiplier = rarityDefinition.incomeMultiplier
					break
				end
			end
			local timeOk, timeValue = pcall(timeProvider)
			local unlockedAt = if timeOk and finite(timeValue) then math.floor(timeValue) else -1
			if finite(baseIncomeMultiplier) and baseIncomeMultiplier > 0 and whole(unlockedAt, 0, math.huge) then
				treeIndexSpeciesName = record.speciesName
				treeIndexEntry = {
					firstUnlockedAt = unlockedAt,
					rarity = record.rarity,
					baseIncomeMultiplier = baseIncomeMultiplier,
				}
				profile.treeIndex[treeIndexSpeciesName] = treeIndexEntry
			end
		end
	end

	local expected = {
		size = record.size,
		sizeMultiplier = record.sizeMultiplier,
		GrowingStartedAtUnix = record.GrowingStartedAtUnix,
		treeIndexSpeciesName = treeIndexSpeciesName,
		treeIndexEntry = treeIndexEntry,
	}
	local ok, confirmed = pcall(saveProvider, player, function(saved: any)
		return growingSaveMatches(saved, id, expected)
	end)
	if ok and confirmed then
		-- Income is enabled only after the Growing record is confirmed durable.
		record.GrowingCommitPending = nil
		IncomeService.recompute(player)
		local byId = retries[player]
		if byId ~= nil then byId[id] = nil end
		setBusy(player, id, false)
		return true
	end
	local delaySeconds = retryDelay(player, id)
	delayProvider(delaySeconds, function()
		if Data.get(player) ~= nil then WateringService.completeGrowing(player, id) end
	end)
	setBusy(player, id, false)
	return false
end

function WateringService.init()
	if started then return end
	started = true
	Net.defineClientEvent("WateringCommitted")
	Net.register("WaterSeed", {
		args = { Net.t.string(100) },
		rate = Config.RateLimits.WaterSeed,
		handler = function(player: Player, id: string)
			task.spawn(WateringService.water, player, id, false)
		end,
	})
	connections[#connections + 1] = Players.PlayerRemoving:Connect(function(player: Player)
		busy[player] = nil
		retries[player] = nil
		growthTimers[player] = nil
		presented[player] = nil
	end)
end

WateringService._test = {
	water = function(player: any, id: string) return WateringService.water(player, id, true) end,
	completeGrowing = WateringService.completeGrowing,
	setDataProvider = function(provider: (player: any) -> any?) dataProvider = provider end,
	setPlotProvider = function(provider: any) plotProvider = provider end,
	setPotValidator = function(provider: (player: any) -> boolean) potValidator = provider end,
	setReachOverride = function(value: number?) reachOverride = value end,
	setModelProvider = function(provider: (id: string) -> Model?) modelProvider = provider end,
	setLuckProvider = function(provider: (player: any, profile: any, record: any) -> any) luckProvider = provider end,
	setSaveProvider = function(provider: (player: any, check: (saved: any) -> boolean) -> boolean) saveProvider = provider end,
	setTimeProvider = function(provider: () -> number) timeProvider = provider end,
	setDelayProvider = function(provider: (number, () -> ()) -> ()) delayProvider = provider end,
	setRollProvider = function(provider: (luck: number) -> any?) rollProvider = provider end,
	reset = function()
		table.clear(busy)
		table.clear(retries)
		table.clear(growthTimers)
		table.clear(presented)
		dataProvider = function(player: Player) return Data.get(player) end
		plotProvider = {
			getPlotId = function(player: any) return PlotService.getPlotId(player) end,
			isOwner = function(player: any, id: string) return PlotService.isOwner(player, id) end,
			getPlotModel = function(player: any) return PlotService.getPlotModel(player) end,
		}
		potValidator = function() return false end
		reachOverride = nil
		modelProvider = function(id: string)
			local folder = Workspace:FindFirstChild("PlantedTrees")
			if folder == nil or not folder:IsA("Folder") then return nil end
			for _, child in ipairs(folder:GetChildren()) do if child:IsA("Model") and child:GetAttribute("PlantedSpecimenId") == id then return child end end
			return nil
		end
		luckProvider = function() return {} end
		saveProvider = function(player: Player, check) return Data.saveConfirmed(player, check) end
		timeProvider = os.time
		delayProvider = function(seconds, callback) task.delay(seconds, callback) end
		rollProvider = function(luck: number) return BranchLuckService.rollSize(luck) end
	end,
	isStarted = function() return started end,
}

return WateringService
```

## `ServerScriptService.Server.MutationService`

```luau
--!strict
-- D94/D95 server-owned mutation commit API.
-- Weather/pet providers call tryApply with server-authored chances; no client remote exists here.
-- Profile writes use the existing Data.saveConfirmed session-locked writer only.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)
local Data = require(script.Parent.Data)
local Transitions = require(script.Parent.SpecimenTransitionService)

local MutationService = {}
local random = Random.new()

local dataProvider: (player: any) -> any? = function(player: Player)
	return Data.get(player)
end
local saveProvider: (player: any, check: (saved: any) -> boolean) -> boolean =
	function(player: Player, check)
		return Data.saveConfirmed(player, check, Config.Data.SaveConfirmTimeoutSeconds)
	end
local randomProvider: () -> number = function()
	return random:NextNumber()
end

local function finite(value: any): boolean
	return type(value) == "number" and value == value and value > -math.huge and value < math.huge
end

local function findRecord(profile: any, specimenId: string): any?
	if type(profile) ~= "table" or type(profile.plot) ~= "table" or type(profile.plot.planted) ~= "table" then
		return nil
	end
	for _, record in ipairs(profile.plot.planted) do
		if type(record) == "table" and record.id == specimenId then
			return record
		end
	end
	return nil
end

local function mutationCount(mutations: any, mutationName: string): (number?, boolean)
	if mutations == nil then return 0, true end
	if type(mutations) ~= "table" then return nil, false end
	local count = 0
	local visited = 0
	for _, item in ipairs(mutations) do
		visited += 1
		if visited > 32 then return nil, false end
		local name = if type(item) == "string" then item elseif type(item) == "table" then item.name else nil
		if type(name) ~= "string" or name == "" then return nil, false end
		if name == mutationName then count += 1 end
	end
	return count, true
end

local function savedHasMutation(saved: any, specimenId: string, mutationName: string): boolean
	local record = findRecord(saved, specimenId)
	if record == nil or record.Stage ~= "PrePlanted" then return false end
	local count, valid = mutationCount(record.mutations, mutationName)
	return valid and count == 1
end

local function persistExisting(player: any, specimenId: string, mutationName: string): boolean
	local ok, confirmed = pcall(saveProvider, player, function(saved: any)
		return savedHasMutation(saved, specimenId, mutationName)
	end)
	return ok and confirmed == true
end

-- Returns true only when the specimen's existing session-locked save confirms the mutation.
-- A failed save leaves the same mutation in memory; a retry confirms that exact mutation without rerolling.
function MutationService.tryApply(
	player: any,
	specimenId: string,
	mutationName: string,
	chance: number,
	allowTestPlayer: boolean?,
	skipChanceRoll: boolean?
): (boolean, string)
	if not allowTestPlayer and (typeof(player) ~= "Instance" or not player:IsA("Player") or player.Parent ~= Players) then
		return false, "invalid or departed player"
	end
	if type(specimenId) ~= "string" or specimenId == "" or #specimenId > 100 then
		return false, "invalid specimen identity"
	end
	if type(mutationName) ~= "string" or #mutationName > 40 then
		return false, "invalid mutation name"
	end
	if not finite(chance) or chance < 0 or chance > 1 then
		return false, "invalid server mutation chance"
	end
	local matrix = (Config.Mutations :: any).IncomeMultiplierByRarity[mutationName]
	if type(matrix) ~= "table" then return false, "mutation is not in the approved ordinary catalogue" end

	local profile = dataProvider(player)
	if type(profile) ~= "table" then return false, "profile is not ready" end
	local record = findRecord(profile, specimenId)
	if record == nil or record.Stage ~= "PrePlanted" then
		return false, "specimen is not in the Pre-planted mutation window"
	end
	local rarity = record.rarity
	local multiplier = matrix[rarity]
	if not finite(multiplier) or multiplier < 1 then
		return false, "mutation is not approved for the specimen rarity"
	end

	if not Transitions.acquire(player, specimenId) then
		return false, "specimen transition already in progress"
	end

	local ok, result, reason = pcall(function()
		-- Re-read all protected values after acquiring the shared watering/mutation lock.
		local currentProfile = dataProvider(player)
		if currentProfile ~= profile then return false, "profile changed during mutation request" end
		local current = findRecord(profile, specimenId)
		if current ~= record or current.Stage ~= "PrePlanted" then
			return false, "specimen left the mutation window"
		end
		local count, valid = mutationCount(current.mutations, mutationName)
		if not valid or count == nil then return false, "specimen mutation data is invalid" end
		if count > 1 then return false, "duplicate mutation data requires repair before mutation" end
		if count == 1 then
			if persistExisting(player, specimenId, mutationName) then
				return true, "mutation already acquired; save confirmed"
			end
			return false, "existing mutation remains pending save confirmation"
		end

		if not skipChanceRoll then
			local roll = randomProvider()
			if not finite(roll) or roll < 0 or roll >= 1 then
				return false, "server mutation roll is invalid"
			end
			if roll >= chance then
				return false, "mutation chance failed"
			end
		end

		local mutations = {}
		if type(current.mutations) == "table" then
			for _, item in ipairs(current.mutations) do
				local name = if type(item) == "string" then item else item.name
				table.insert(mutations, name)
			end
		end
		table.insert(mutations, mutationName)
		table.sort(mutations)
		current.mutations = mutations

		local confirmed = persistExisting(player, specimenId, mutationName)
		if confirmed then
			return true, "mutation committed and save confirmed"
		end
		-- Do not roll again: the mutation remains attached in memory and the next
		-- provider opportunity can only retry confirmation, never RNG.
		return false, "mutation attached; save confirmation pending"
	end)

	Transitions.release(player, specimenId)
	if not ok then return false, "mutation transaction failed safely" end
	return result == true, tostring(reason)
end

-- A provider that already passed its server-side chance (for example, D97's
-- player-level weather pulse) uses this path. It commits under the same lock without a second RNG roll.
function MutationService.commitProviderResult(
	player: any,
	specimenId: string,
	mutationName: string
): (boolean, string)
	return MutationService.tryApply(player, specimenId, mutationName, 1, false, true)
end

function MutationService.hasMutation(profile: any, specimenId: string, mutationName: string): boolean
	local record = findRecord(profile, specimenId)
	if record == nil then return false end
	local count, valid = mutationCount(record.mutations, mutationName)
	return valid and count == 1
end

function MutationService.init()
	-- Intentionally no provider scheduler or client remote is started until an approved
	-- weather/pet provider and client HUD are integrated.
end

MutationService._test = {
	tryApply = function(player: any, specimenId: string, mutationName: string, chance: number)
		return MutationService.tryApply(player, specimenId, mutationName, chance, true)
	end,
	commitProviderResult = function(player: any, specimenId: string, mutationName: string)
		return MutationService.tryApply(player, specimenId, mutationName, 1, true, true)
	end,
	setDataProvider = function(provider: (player: any) -> any?) dataProvider = provider end,
	setSaveProvider = function(provider: (player: any, check: (saved: any) -> boolean) -> boolean) saveProvider = provider end,
	setRandomProvider = function(provider: () -> number) randomProvider = provider end,
	reset = function()
		dataProvider = function(player: Player) return Data.get(player) end
		saveProvider = function(player: Player, check)
			return Data.saveConfirmed(player, check, Config.Data.SaveConfirmTimeoutSeconds)
		end
		randomProvider = function() return random:NextNumber() end
	end,
}

return MutationService
```

## `ServerScriptService.Server.SpecimenTransitionService`

```luau
--!strict
-- Shared per-player/specimen transition lock for mutation, watering and future shovel transactions.
-- This is an in-memory arbitration guard, not a persistence layer. Data remains the only profile writer.
local Players = game:GetService("Players")

local SpecimenTransitionService = {}
local locks: { [any]: { [string]: boolean } } = {}

function SpecimenTransitionService.acquire(player: any, specimenId: string): boolean
	if player == nil or type(specimenId) ~= "string" or specimenId == "" or #specimenId > 100 then
		return false
	end
	local byId = locks[player]
	if byId == nil then
		byId = {}
		locks[player] = byId
	end
	if byId[specimenId] then
		return false
	end
	byId[specimenId] = true
	return true
end

function SpecimenTransitionService.release(player: any, specimenId: string)
	local byId = locks[player]
	if byId == nil then return end
	byId[specimenId] = nil
	if next(byId) == nil then locks[player] = nil end
end

function SpecimenTransitionService.isBusy(player: any, specimenId: string): boolean
	local byId = locks[player]
	return byId ~= nil and byId[specimenId] == true
end

function SpecimenTransitionService.init()
	Players.PlayerRemoving:Connect(function(player: Player)
		locks[player] = nil
	end)
end

SpecimenTransitionService._test = {
	reset = function() table.clear(locks) end,
}

return SpecimenTransitionService
```

## `ServerScriptService.Server.BranchConverterService`

```luau
--!strict
-- One-specimen Branch conversion primitive.
-- No RemoteEvent, machine model, queue, or batch behavior is enabled until the owner/modeler supplies the converter adapter.
-- The delivered specimen keeps its original id and provenance; only status and inventory counts move.
local Players = game:GetService("Players")
local Config = require(game:GetService("ReplicatedStorage").Shared.Config)
local Data = require(script.Parent.Data)

local BranchConverterService = {}

local busy: { [Player]: boolean } = {}
local started = false

local dataProvider: (player: any) -> any? = function(player: Player)
	return Data.get(player)
end

local saveProvider: (player: any, check: (saved: any) -> boolean) -> boolean =
	function(player: Player, check)
		return Data.saveConfirmed(player, check, Config.Data.SaveConfirmTimeoutSeconds)
	end

-- Fail closed until a future server-side adapter proves the player is using their own plot's converter.
local converterValidator: (player: any) -> boolean = function()
	return false
end

local waitProvider: (seconds: number) -> () = function(seconds: number)
	task.wait(seconds)
end

local function finite(value: any): boolean
	return type(value) == "number" and value == value and value > -math.huge and value < math.huge
end

local function whole(value: any): boolean
	return finite(value) and value >= 0 and value % 1 == 0
end

local function findSpecimen(profile: any, id: string): any?
	if type(profile) ~= "table" or type(profile.specimens) ~= "table" then
		return nil
	end
	for _, specimen in ipairs(profile.specimens) do
		if type(specimen) == "table" and specimen.id == id then
			return specimen
		end
	end
	return nil
end

local function inventoryCounts(profile: any, speciesName: string): (number?, number?)
	if type(profile.stumps) ~= "table" or type(profile.seeds) ~= "table" then
		return nil, nil
	end
	local stumpCount = profile.stumps[speciesName] or 0
	local seedCount = profile.seeds[speciesName] or 0
	if not whole(stumpCount) or not whole(seedCount) then
		return nil, nil
	end
	return stumpCount, seedCount
end

local function sameProvenance(saved: any, expected: any): boolean
	for _, field in ipairs({
		"id", "speciesName", "rarity", "biomeTier", "sourceTreeId", "obtainedAt",
		"initialAwardUserId", "lastHolderUserId", "stolenFromUserId", "qualifyingReturnerUserId",
	}) do
		if saved[field] ~= expected[field] then
			return false
		end
	end
	return true
end

local function saveMatches(
	savedProfile: any,
	expected: any,
	expectedStumps: number,
	expectedSeeds: number
): boolean
	if type(savedProfile) ~= "table"
		or type(savedProfile.stumps) ~= "table"
		or type(savedProfile.seeds) ~= "table" then
		return false
	end
	local savedRecord = findSpecimen(savedProfile, expected.id)
	if savedRecord == nil or savedRecord.status ~= "Seed" or not sameProvenance(savedRecord, expected) then
		return false
	end
	return (savedProfile.stumps[expected.speciesName] or 0) == expectedStumps
		and (savedProfile.seeds[expected.speciesName] or 0) == expectedSeeds
end

local function confirmConverted(
	player: Player,
	profile: any,
	record: any,
	stumpCount: number,
	seedCount: number
): (boolean, string)
	if record.status ~= "Seed" then
		return false, "specimen is not in the converted state"
	end
	local expected = table.clone(record)
	local ok, confirmed = pcall(saveProvider, player, function(saved: any)
		return saveMatches(saved, expected, stumpCount, seedCount)
	end)
	if ok and confirmed == true then
		return true, "already converted"
	end
	-- Never increment counts or create a second specimen on an ambiguous save.
	-- A retry confirms this same in-memory transition if it has since reached storage.
	return false, "conversion is pending save confirmation"
end

function BranchConverterService.convertOne(
	player: any,
	specimenId: string,
	allowTestPlayer: boolean?
): (boolean, string)
	if not allowTestPlayer and (typeof(player) ~= "Instance" or not player:IsA("Player")) then
		return false, "invalid sender"
	end
	if player.Parent ~= Players then
		return false, "player has left"
	end
	if type(specimenId) ~= "string" or specimenId == "" or #specimenId > 100 then
		return false, "invalid specimen identity"
	end
	if busy[player] then
		return false, "another conversion is already processing"
	end

	local profile = dataProvider(player)
	if type(profile) ~= "table" or type(profile.specimens) ~= "table"
		or type(profile.stumps) ~= "table" or type(profile.seeds) ~= "table" then
		return false, "profile inventory is not ready"
	end

	local record = findSpecimen(profile, specimenId)
	if record == nil then
		return false, "specimen is not in inventory"
	end
	local speciesName = record.speciesName
	if type(speciesName) ~= "string" or speciesName == "" then
		return false, "specimen species is invalid"
	end

	local stumpCount, seedCount = inventoryCounts(profile, speciesName)
	if stumpCount == nil or seedCount == nil then
		return false, "inventory counts are invalid"
	end

	-- Idempotent recovery path: a previous call already moved the specimen in memory.
	if record.status == "Seed" then
		if seedCount < 1 then
			return false, "converted specimen has no matching Branch inventory"
		end
		busy[player] = true
		local ok, confirmed, message = pcall(confirmConverted, player, profile, record, stumpCount, seedCount)
		busy[player] = nil
		if not ok then
			warn("[BranchConverterService] retry confirmation failed: " .. tostring(confirmed))
			return false, "conversion remains pending"
		end
		return confirmed, message
	end
	if record.status ~= "Stored" then
		return false, "specimen is not a delivered stump"
	end
	if stumpCount < 1 then
		return false, "delivered stump count does not match the specimen"
	end

	local valid, canUseConverter = pcall(converterValidator, player)
	if not valid or canUseConverter ~= true then
		return false, "owned Branch Converter is not available"
	end

	busy[player] = true
	local ok, converted, message = pcall(function()
		waitProvider(Config.BranchConverter.ConversionDurationSeconds)
		if player.Parent ~= Players or dataProvider(player) ~= profile then
			return false, "player profile is no longer active"
		end
		local stillValid, stillAtConverter = pcall(converterValidator, player)
		if not stillValid or stillAtConverter ~= true then
			return false, "Branch Converter validation was lost"
		end

		local current = findSpecimen(profile, specimenId)
		if current ~= record or current.status ~= "Stored" then
			return false, "specimen changed during conversion"
		end
		local currentStumps, currentSeeds = inventoryCounts(profile, speciesName)
		if currentStumps == nil or currentSeeds == nil or currentStumps < 1 then
			return false, "inventory changed during conversion"
		end
		local nextSeeds = currentSeeds + 1
		if not whole(nextSeeds) or nextSeeds <= currentSeeds then
			return false, "Branch inventory count cannot be represented safely"
		end

		-- One identity moves from Stored to Seed. Provenance fields are left untouched.
		current.status = "Seed"
		profile.stumps[speciesName] = if currentStumps == 1 then nil else currentStumps - 1
		profile.seeds[speciesName] = nextSeeds

		local expected = table.clone(current)
		local expectedStumps = currentStumps - 1
		local saveOk, saved = pcall(saveProvider, player, function(snapshot: any)
			return saveMatches(snapshot, expected, expectedStumps, nextSeeds)
		end)
		if saveOk and saved == true then
			return true, "converted"
		end
		-- Result may be unknown. Keep the single locked transition in memory;
		-- retries confirm it and never grant another Branch.
		return false, "conversion is pending save confirmation"
	end)
	busy[player] = nil

	if not ok then
		warn("[BranchConverterService] conversion failed safely: " .. tostring(converted))
		return false, "conversion failed safely"
	end
	return converted == true, tostring(message)
end

function BranchConverterService.init()
	started = true
end

function BranchConverterService.start()
	-- Interaction, proximity, remote, and any future queue are intentionally not registered here.
end

BranchConverterService._test = {
	convertOne = function(player: any, id: string)
		return BranchConverterService.convertOne(player, id, true)
	end,
	setDataProvider = function(provider: (player: any) -> any?)
		dataProvider = provider
	end,
	setSaveProvider = function(provider: (player: any, check: (saved: any) -> boolean) -> boolean)
		saveProvider = provider
	end,
	setConverterValidator = function(provider: (player: any) -> boolean)
		converterValidator = provider
	end,
	setWaitProvider = function(provider: (seconds: number) -> ())
		waitProvider = provider
	end,
	getConversionDurationSeconds = function(): number
		return Config.BranchConverter.ConversionDurationSeconds
	end,
	reset = function()
		table.clear(busy)
		dataProvider = function(player: Player) return Data.get(player) end
		saveProvider = function(player: Player, check)
			return Data.saveConfirmed(player, check, Config.Data.SaveConfirmTimeoutSeconds)
		end
		converterValidator = function() return false end
		waitProvider = function(seconds: number) task.wait(seconds) end
		started = false
	end,
}

return BranchConverterService
```

## `ServerScriptService.Server.PlantingService`

```luau
--!strict
-- Server-authoritative free-placement planting.
-- Seed identity moves from profile.specimens into profile.plot.planted without being copied.
-- Tree Models are cloned only from owner/modeler-supplied ServerStorage templates.
-- No UI, growth visuals, models, animations or VFX are authored here.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")
local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(script.Parent.Net)
local Data = require(script.Parent.Data)
local PlotService = require(script.Parent.PlotService)
local IncomeService = require(script.Parent.IncomeService)
local BranchLuckService = require(script.Parent.BranchLuckService)

local PlantingService = {}

local plantedFolder: Folder? = nil
local plantingBusy: { [Player]: boolean } = {}
local plantedModelsById: { [string]: Model } = {}
local connections: { RBXScriptConnection } = {}
local started = false
local warnedMissingReach = false
local warnedMissingTemplates = false
local warnedMissingBranchAdapter = false
local restoring: { [Player]: boolean } = {}
local pendingRecovery: { [Player]: { any } } = {}
local recoveryScheduled: { [Player]: boolean } = {}

local dataProvider: (player: any) -> any? = function(player: Player)
	return Data.get(player)
end
local plotProvider = {
	getPlotId = function(player: any)
		return PlotService.getPlotId(player)
	end,
	isOwner = function(player: any, plotId: string)
		return PlotService.isOwner(player, plotId)
	end,
	getPlotModel = function(player: any)
		return PlotService.getPlotModel(player)
	end,
}
local reachOverride: number? = nil
local branchModelBuilder: ((seedSpecimen: any) -> Model?)? = nil

local function isFinite(value: any): boolean
	return type(value) == "number"
		and value == value
		and value > -math.huge
		and value < math.huge
end

local function isWhole(value: any, minimum: number, maximum: number): boolean
	return isFinite(value)
		and value % 1 == 0
		and value >= minimum
		and value <= maximum
end

local function getPlotContext(player: any): (string?, Model?)
	local plotId = plotProvider.getPlotId(player)
	if type(plotId) ~= "string" or plotId == "" then
		return nil, nil
	end
	if not plotProvider.isOwner(player, plotId) then
		return nil, nil
	end
	local plotModel = plotProvider.getPlotModel(player)
	if plotModel == nil or not plotModel:IsA("Model") or not plotModel:IsDescendantOf(Workspace) then
		return plotId, nil
	end
	return plotId, plotModel
end

local function getPlantReach(): number?
	if reachOverride ~= nil then
		return if isFinite(reachOverride) and reachOverride > 0 then reachOverride else nil
	end
	local configured = (Config.Planting :: any).PlantReachStuds
	if not isFinite(configured) or configured <= 0 then
		if not warnedMissingReach then
			warnedMissingReach = true
			warn("[PlantingService] PlantSeed is fail-closed: approved Planting.PlantReachStuds is missing from Config")
		end
		return nil
	end
	return configured
end

local function findSpeciesDefinition(speciesName: string): (number?, string?)
	for tier, roster in pairs(Config.Trees.SpeciesByBiome) do
		if type(roster) == "table" then
			for rarity, configuredName in pairs(roster) do
				if configuredName == speciesName then
					return tier, rarity
				end
			end
		end
	end
	return nil, nil
end

local function findRarityDefinition(rarityName: string): any?
	for _, definition in ipairs(Config.Trees.Rarities) do
		if definition.name == rarityName then
			return definition
		end
	end
	return nil
end

local function normalizeMutations(mutations: any): ({ string }?, string?)
	if mutations == nil then
		return {}, nil
	end
	if type(mutations) ~= "table" then
		return nil, "seed mutation data is invalid"
	end

	local result: { string } = {}
	local seen: { [string]: boolean } = {}
	for _, item in ipairs(mutations) do
		local name = if type(item) == "string" then item elseif type(item) == "table" then item.name else nil
		if type(name) ~= "string" or name == "" then
			return nil, "seed mutation record is invalid"
		end
		if name == "Celestial" then
			return nil, "Celestial is reserved for the Colossal event specimen"
		end
		if Config.Mutations.IncomeMultiplierByRarity[name] == nil then
			return nil, "seed contains an unrecognized mutation"
		end
		if not seen[name] then
			seen[name] = true
			table.insert(result, name)
		end
	end
	table.sort(result)
	return result, nil
end

local function findSeedSpecimen(profile: any, seedId: string): (number?, any?)
	if type(profile.specimens) ~= "table" then
		return nil, nil
	end
	for index, specimen in ipairs(profile.specimens) do
		if type(specimen) == "table" and specimen.id == seedId then
			return index, specimen
		end
	end
	return nil, nil
end

local function getTreeTemplate(speciesName: string, biomeTier: number): Model?
	local folder = ServerStorage:FindFirstChild(Config.Planting.TemplateFolderName)
	if folder == nil or not folder:IsA("Folder") then
		if not warnedMissingTemplates then
			warnedMissingTemplates = true
			warn("[PlantingService] planted trees are unavailable: owner-supplied PlantedTreeTemplates folder is missing")
		end
		return nil
	end

	for _, candidate in ipairs(folder:GetChildren()) do
		if candidate:IsA("Model")
			and candidate:GetAttribute("SpeciesName") == speciesName
			and candidate:GetAttribute("BiomeTier") == biomeTier then
			return candidate
		end
	end
	return nil
end

local function getCharacterRoot(player: any): (Model?, Humanoid?, BasePart?)
	local character = player.Character
	if typeof(character) ~= "Instance" or not character:IsA("Model") then
		return nil, nil, nil
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if humanoid == nil or not humanoid:IsA("Humanoid") or humanoid.Health <= 0 then
		return nil, nil, nil
	end
	if root == nil or not root:IsA("BasePart") then
		return nil, nil, nil
	end
	return character, humanoid, root
end

local function pointInsidePlotBounds(plotModel: Model, point: Vector3): boolean
	local boundsCFrame, boundsSize = plotModel:GetBoundingBox()
	local localPoint = boundsCFrame:PointToObjectSpace(point)
	local half = boundsSize * 0.5
	return math.abs(localPoint.X) <= half.X
		and math.abs(localPoint.Z) <= half.Z
end

local function findGround(plotModel: Model, character: Model, requestedPosition: Vector3): RaycastResult?
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { character }
	params.IgnoreWater = true

	local result = Workspace:Raycast(
		requestedPosition + Vector3.new(0, 12, 0),
		Vector3.new(0, -50, 0),
		params
	)
	if result == nil then
		return nil
	end

	local groundValid = if result.Instance:IsA("BasePart")
		then result.Instance.CanCollide
		else result.Instance == Workspace.Terrain and result.Material ~= Enum.Material.Air
	if not groundValid or not pointInsidePlotBounds(plotModel, result.Position) then
		return nil
	end
	if result.Instance ~= Workspace.Terrain and not result.Instance:IsDescendantOf(plotModel) then
		return nil
	end
	return result
end

local function createPlantedFolder(): Folder
	local existing = Workspace:FindFirstChild("PlantedTrees")
	if existing ~= nil and existing:IsA("Folder") then
		return existing
	end
	local folder = Instance.new("Folder")
	folder.Name = "PlantedTrees"
	folder.Parent = Workspace
	return folder
end

local function treeFootprintInsidePlot(plotModel: Model, boundsCFrame: CFrame, boundsSize: Vector3): boolean
	local plotCFrame, plotSize = plotModel:GetBoundingBox()
	local plotHalfX = plotSize.X * 0.5
	local plotHalfZ = plotSize.Z * 0.5
	local treeHalfX = boundsSize.X * 0.5
	local treeHalfZ = boundsSize.Z * 0.5

	-- Check all four rotated footprint corners, not only the requested center point.
	for _, xSign in ipairs({ -1, 1 }) do
		for _, zSign in ipairs({ -1, 1 }) do
			local worldCorner = boundsCFrame:PointToWorldSpace(Vector3.new(xSign * treeHalfX, 0, zSign * treeHalfZ))
			local localCorner = plotCFrame:PointToObjectSpace(worldCorner)
			if math.abs(localCorner.X) > plotHalfX - 0.05 or math.abs(localCorner.Z) > plotHalfZ - 0.05 then
				return false
			end
		end
	end
	return true
end

local function placeTreeModel(
	model: Model,
	plotModel: Model,
	character: Model?,
	groundPosition: Vector3,
	yawDegrees: number
): (boolean, string?)
	if not isFinite(yawDegrees) then
		return false, "plant rotation is invalid"
	end
	local folder = plantedFolder
	if folder == nil then
		return false, "planted-tree folder is not initialized"
	end

	local pivot = model:GetPivot()
	local boundsCFrame, boundsSize = model:GetBoundingBox()
	local boundsRelativeToPivot = pivot:ToObjectSpace(boundsCFrame)
	local targetBounds = CFrame.new(groundPosition + Vector3.new(0, boundsSize.Y * 0.5, 0))
		* CFrame.Angles(0, math.rad(yawDegrees), 0)
	if not treeFootprintInsidePlot(plotModel, targetBounds, boundsSize) then
		return false, "planting tree footprint extends outside plot bounds"
	end
	local targetPivot = targetBounds * boundsRelativeToPivot:Inverse()
	model:PivotTo(targetPivot)

	for _, descendant in ipairs(model:GetDescendants()) do
		if descendant:IsA("BasePart") then
			descendant.Anchored = true
		end
	end

	local overlapParams = OverlapParams.new()
	overlapParams.FilterType = Enum.RaycastFilterType.Exclude
	-- The plot Model is excluded because its own floor/walls define the planting area.
	-- The PlantedTrees folder is deliberately NOT excluded: existing planted trees are obstructions.
	local ignore: { Instance } = { plotModel, model }
	for _, otherPlayer in ipairs(Players:GetPlayers()) do
		local otherCharacter = otherPlayer.Character
		if otherCharacter ~= nil then
			table.insert(ignore, otherCharacter)
		end
	end
	overlapParams.FilterDescendantsInstances = ignore

	local querySize = Vector3.new(
		math.max(0.1, boundsSize.X - 0.1),
		math.max(0.1, boundsSize.Y - 0.1),
		math.max(0.1, boundsSize.Z - 0.1)
	)
	local overlaps = Workspace:GetPartBoundsInBox(targetBounds, querySize, overlapParams)
	if #overlaps > 0 then
		return false, "planting space is obstructed"
	end

	model.Parent = folder
	return true, nil
end

local function getPlotCapacity(profile: any): number
	local storedExpansion = if type(profile.plot) == "table" then profile.plot.expansion else 0
	-- ProfileSchema still accepts historical levels 9-10 so older saves remain loadable.
	-- D69 clamps their effective gameplay capacity to the new eight-upgrade maximum.
	if not isWhole(storedExpansion, 0, Config.Data.MaxPlotExpansions) then
		storedExpansion = 0
	end
	local expansion = math.min(storedExpansion, Config.Planting.MaxExpansion)
	return Config.Planting.BaseCapacity + expansion * Config.Planting.CapacityPerExpansion
end

local function getPlantedRecordIndex(profile: any, specimenId: string): number?
	for index, record in ipairs(profile.plot.planted) do
		if type(record) == "table" and record.id == specimenId then
			return index
		end
	end
	return nil
end

local function existingPlantedModel(specimenId: string): Model?
	local folder = plantedFolder
	if folder == nil then
		return nil
	end
	for _, descendant in ipairs(folder:GetChildren()) do
		if descendant:IsA("Model") and descendant:GetAttribute("PlantedSpecimenId") == specimenId then
			return descendant
		end
	end
	return nil
end

local function buildPlantedModel(
	seedSpecimen: any,
	plotModel: Model,
	character: Model?,
	groundPosition: Vector3,
	yawDegrees: number,
	sizeName: string,
	mutations: { string }
): (Model?, string?)
	local speciesName = seedSpecimen.speciesName
	local biomeTier = seedSpecimen.biomeTier
	if type(speciesName) ~= "string" or not isWhole(biomeTier, 1, #Config.World.Biomes) then
		return nil, "seed species data is invalid"
	end
	local template = getTreeTemplate(speciesName, biomeTier)
	if template == nil then
		return nil, "owner-supplied planted-tree template is missing"
	end

	local clone = template:Clone()
	clone.Name = speciesName .. "_Planted"
	clone:SetAttribute("SpeciesName", speciesName)
	clone:SetAttribute("BiomeTier", biomeTier)
	clone:SetAttribute("Rarity", seedSpecimen.rarity)
	clone:SetAttribute("Size", sizeName)
	clone:SetAttribute("PlantedTree", true)
	clone:SetAttribute("OwnerUserId", nil)

	local placementOk, placementReason = placeTreeModel(clone, plotModel, character, groundPosition, yawDegrees)
	if not placementOk then
		clone:Destroy()
		return nil, placementReason
	end
	return clone, nil
end

local function buildPrePlantedBranch(
	seedSpecimen: any,
	plotModel: Model,
	character: Model?,
	groundPosition: Vector3,
	yawDegrees: number
): (Model?, string?)
	if branchModelBuilder == nil then
		if not warnedMissingBranchAdapter then
			warnedMissingBranchAdapter = true
			warn("[PlantingService] PlantSeed is fail-closed: owner-supplied Branch model adapter is not connected")
		end
		return nil, "owner-supplied Branch model adapter is not connected"
	end
	local ok, model = pcall(branchModelBuilder, seedSpecimen)
	if not ok or typeof(model) ~= "Instance" or not model:IsA("Model") or model.Parent ~= nil then
		return nil, "Branch model adapter did not return a fresh Model"
	end
	model.Name = tostring(seedSpecimen.speciesName) .. "_PrePlantedBranch"
	model:SetAttribute("SpeciesName", seedSpecimen.speciesName)
	model:SetAttribute("BiomeTier", seedSpecimen.biomeTier)
	model:SetAttribute("Rarity", seedSpecimen.rarity)
	model:SetAttribute("PrePlantedBranch", true)
	model:SetAttribute("PlantedTree", nil)
	local placed, reason = placeTreeModel(model, plotModel, character, groundPosition, yawDegrees)
	if not placed then model:Destroy(); return nil, reason end
	return model, nil
end

local function processPlant(
	player: any,
	seedId: string,
	requestedPosition: Vector3,
	allowTestPlayer: boolean
): (boolean, string, any?)
	if not allowTestPlayer and (typeof(player) ~= "Instance" or not player:IsA("Player")) then
		return false, "invalid sender", nil
	end
	if player.Parent ~= Players then
		return false, "sender has left", nil
	end
	if plantingBusy[player] then
		return false, "plant request already in progress", nil
	end
	if type(seedId) ~= "string" or seedId == "" or #seedId > 100 then
		return false, "invalid seed identity", nil
	end
	if typeof(requestedPosition) ~= "Vector3"
		or not isFinite(requestedPosition.X)
		or not isFinite(requestedPosition.Y)
		or not isFinite(requestedPosition.Z) then
		return false, "invalid planting position", nil
	end

	local plotId, plotModel = getPlotContext(player)
	if plotId == nil or plotModel == nil then
		return false, "player has no uniquely owned plot model", nil
	end

	local profile = dataProvider(player)
	if type(profile) ~= "table"
		or type(profile.seeds) ~= "table"
		or type(profile.specimens) ~= "table"
		or type(profile.plot) ~= "table"
		or type(profile.plot.planted) ~= "table" then
		return false, "profile inventory is not ready", nil
	end

	local seedIndex, seedSpecimen = findSeedSpecimen(profile, seedId)
	if seedIndex == nil or type(seedSpecimen) ~= "table" or seedSpecimen.status ~= "Seed" then
		return false, "seed specimen is not available for planting", nil
	end
	local speciesName = seedSpecimen.speciesName
	if type(speciesName) ~= "string" then
		return false, "seed species is invalid", nil
	end
	local seedCount = profile.seeds[speciesName]
	if not isWhole(seedCount, 1, 1e9) then
		return false, "player does not own this seed", nil
	end

	local biomeTier, catalogueRarity = findSpeciesDefinition(speciesName)
	if biomeTier == nil or catalogueRarity == nil then
		return false, "seed species is not in the approved tree catalogue", nil
	end
	if seedSpecimen.biomeTier ~= biomeTier or seedSpecimen.rarity ~= catalogueRarity then
		return false, "seed metadata does not match the approved species catalogue", nil
	end
	if findRarityDefinition(catalogueRarity) == nil then
		return false, "seed rarity is invalid", nil
	end

	if getPlantedRecordIndex(profile, seedId) ~= nil then
		return false, "specimen is already planted", nil
	end
	if #profile.plot.planted >= getPlotCapacity(profile) then
		return false, "plot is at planted-tree capacity", nil
	end

	local reach = getPlantReach()
	if reach == nil then
		return false, "planting reach is not configured", nil
	end
	local character, _humanoid, root = getCharacterRoot(player)
	if character == nil or root == nil then
		return false, "character is not alive or ready", nil
	end
	if (root.Position - requestedPosition).Magnitude > reach then
		return false, "planting position is outside valid reach", nil
	end
	local ground = findGround(plotModel, character, requestedPosition)
	if ground == nil then
		return false, "position is not clear valid ground inside the owned plot", nil
	end

	local mutations, mutationError = normalizeMutations(seedSpecimen.mutations)
	if mutations == nil then
		return false, mutationError or "seed mutation data is invalid", nil
	end
	-- D77: placement creates a waiting PrePlanted Branch. Size is rolled only at Watering.
	local plantedModel, modelError = buildPrePlantedBranch(
		seedSpecimen,
		plotModel,
		character,
		ground.Position,
		root.Orientation.Y
	)
	if plantedModel == nil then
		return false, modelError or "planted tree model could not be prepared", nil
	end

	plantingBusy[player] = true
	-- Credit passive income under the old plot state before consuming/adding the seed.
	IncomeService.creditNow(player)

	local plantedAt = os.time()
	-- Clone the full specimen record so source-tree and qualifying-returner provenance survive.
	-- Replace only the inventory status and fields owned by the planted lifecycle.
	local plantedRecord = table.clone(seedSpecimen)
	plantedRecord.status = nil
	plantedRecord.Stage = "PrePlanted"
	plantedRecord.SeedLuck = {
		OnlineSeconds = 0,
		OfflineSecondsCredited = 0,
		LastCheckpointAtUnix = plantedAt,
	}
	plantedRecord.id = seedId
	plantedRecord.speciesName = speciesName
	plantedRecord.rarity = catalogueRarity
	plantedRecord.biomeTier = biomeTier
	plantedRecord.mutations = mutations
	plantedRecord.position = {
		x = ground.Position.X,
		y = ground.Position.Y,
		z = ground.Position.Z,
	}
	plantedRecord.yawDegrees = root.Orientation.Y
	plantedRecord.plantedAt = plantedAt
	plantedRecord.plotId = plotId

	-- No yield occurs between inventory validation and this atomic profile transition.
	local originalSeedCount = seedCount
	table.remove(profile.specimens, seedIndex)
	profile.seeds[speciesName] = if originalSeedCount == 1 then nil else originalSeedCount - 1
	table.insert(profile.plot.planted, plantedRecord)
	BranchLuckService.registerPlacedRecord(player, plantedRecord)
	plantedModel:SetAttribute("PlantedSpecimenId", seedId)
	plantedModel:SetAttribute("OwnerUserId", if typeof(player) == "Instance" and player:IsA("Player") then player.UserId else nil)
	plantedModel:SetAttribute("PlotId", plotId)
	plantedModelsById[seedId] = plantedModel
	plantingBusy[player] = nil

	local incomeRate = IncomeService.recompute(player)
	plantedModel:SetAttribute("IncomePerSecond", incomeRate)
	return true, "planted", plantedRecord
end

local function restoreOne(player: Player, profile: any, record: any)
	if type(record) ~= "table" or type(record.id) ~= "string" or existingPlantedModel(record.id) ~= nil then return end
	local plotId, plotModel = getPlotContext(player)
	if plotId == nil or plotModel == nil or record.plotId ~= plotId then return end
	if type(record.position) ~= "table"
		or not isFinite(record.position.x) or not isFinite(record.position.y) or not isFinite(record.position.z)
		or not isFinite(record.yawDegrees) then
		warn("[PlantingService] persisted planted record has invalid placement data; keeping profile record")
		return
	end
	local position = Vector3.new(record.position.x, record.position.y, record.position.z)
	if not pointInsidePlotBounds(plotModel, position) then
		warn("[PlantingService] persisted planted record is outside current plot bounds; keeping profile record")
		return
	end

	local clone: Model?
	local reason: string?
	if record.Stage == "PrePlanted" then
		clone, reason = buildPrePlantedBranch(
			{ speciesName = record.speciesName, biomeTier = record.biomeTier, rarity = record.rarity },
			plotModel, nil, position, record.yawDegrees
		)
	elseif record.Stage == "Growing" then
		local mutations, mutationError = normalizeMutations(record.mutations)
		if mutations == nil then
			warn("[PlantingService] could not restore Growing tree mutations: " .. tostring(mutationError))
			return
		end
		clone, reason = buildPlantedModel(
			{ speciesName = record.speciesName, biomeTier = record.biomeTier, rarity = record.rarity },
			plotModel, nil, position, record.yawDegrees, record.size, mutations
		)
	else
		return
	end
	if clone == nil then
		if reason ~= nil then warn("[PlantingService] planted visual restore deferred: " .. tostring(reason)) end
		return
	end
	clone:SetAttribute("PlantedSpecimenId", record.id)
	clone:SetAttribute("OwnerUserId", player.UserId)
	clone:SetAttribute("PlotId", plotId)
	plantedModelsById[record.id] = clone
end

local restorePlayer: (player: Player) -> ()

local function scheduleRecoveryRetry(player: Player)
	if recoveryScheduled[player] then return end
	recoveryScheduled[player] = true
	task.delay(5, function()
		recoveryScheduled[player] = nil
		if player.Parent == Players and Data.get(player) ~= nil then
			task.defer(restorePlayer, player)
		end
	end)
end

local function confirmPendingRecovery(player: Player): boolean
	local pending = pendingRecovery[player]
	if pending == nil or #pending == 0 then return true end
	local profile = Data.get(player)
	if profile == nil then return false end
	local expectedById = {}
	for _, expected in ipairs(pending) do expectedById[expected.id] = expected end
	local confirmed = Data.saveConfirmed(player, function(saved: any)
		if type(saved) ~= "table" or type(saved.plot) ~= "table" or type(saved.plot.planted) ~= "table" then return false end
		local found = {}
		for _, record in ipairs(saved.plot.planted) do
			local expected = type(record) == "table" and expectedById[record.id] or nil
			if expected ~= nil and record.Stage == "Growing" and record.size == expected.size
				and record.sizeMultiplier == expected.sizeMultiplier
				and record.GrowingStartedAtUnix == expected.GrowingStartedAtUnix
				and record.GrowingCommitPending == true then
				found[record.id] = true
			end
		end
		for id in pairs(expectedById) do if not found[id] then return false end end
		return true
	end)
	if confirmed then
		for _, expected in ipairs(pending) do
			for _, record in ipairs(profile.plot.planted) do
				if record.id == expected.id and record.Stage == "Growing" and record.GrowingCommitPending == true then
					record.GrowingCommitPending = nil
				end
			end
		end
		pendingRecovery[player] = nil
		return true
	end
	scheduleRecoveryRetry(player)
	return false
end

local function recoverWateringRecords(player: Player, profile: any)
	local pending = pendingRecovery[player] or {}
	local known = {}
	for _, item in ipairs(pending) do known[item.id] = true end
	for _, record in ipairs(profile.plot.planted) do
		if type(record) == "table" and (record.Stage == "Watering" or (record.Stage == "Growing" and record.GrowingCommitPending == true)) then
			local definition = BranchLuckService.getSizeDefinition(record.Watering and record.Watering.RolledSize)
			if definition == nil or type(record.Watering) ~= "table"
				or not isWhole(record.Watering.AcceptedAtUnix, 0, math.huge) then
				warn("[PlantingService] Watering/Growing recovery lacks a valid stored roll; keeping the record locked")
				return false
			end
			if not known[record.id] then
				-- The durable Watering result is authoritative. No RNG and no full-reel replay.
				if record.Stage == "Watering" then
					record.Stage = "Growing"
					record.size = definition.name
					record.sizeMultiplier = definition.multiplier
					record.GrowingStartedAtUnix = os.time()
					record.GrowingCommitPending = true
				end
				table.insert(pending, {
					id = record.id,
					size = definition.name,
					sizeMultiplier = definition.multiplier,
					GrowingStartedAtUnix = record.GrowingStartedAtUnix,
				})
				known[record.id] = true
			end
		end
	end
	if #pending > 0 then pendingRecovery[player] = pending end
	return confirmPendingRecovery(player)
end

restorePlayer = function(player: Player)
	if restoring[player] then return end
	restoring[player] = true
	local profile = dataProvider(player)
	if profile == nil then profile = Data.waitFor(player) end
	if player.Parent ~= Players or type(profile) ~= "table"
		or type(profile.plot) ~= "table" or type(profile.plot.planted) ~= "table" then
		restoring[player] = nil
		return
	end
	if not recoverWateringRecords(player, profile) then
		restoring[player] = nil
		return
	end
	for _, record in ipairs(profile.plot.planted) do restoreOne(player, profile, record) end
	IncomeService.recompute(player)
	restoring[player] = nil
end
local function retryRestoreAll()
	for _, player in ipairs(Players:GetPlayers()) do
		task.defer(restorePlayer, player)
	end
end

local function onWorldDescendantAdded(instance: Instance)
	if instance:IsA("Model") and table.find(Config.World.PlotIds, instance.Name) ~= nil then
		task.defer(retryRestoreAll)
	end
end

function PlantingService.init()
	if started then
		return
	end
	started = true
	plantedFolder = createPlantedFolder()

	table.insert(connections, Workspace.DescendantAdded:Connect(onWorldDescendantAdded))
	table.insert(connections, Players.PlayerAdded:Connect(function(player)
		task.spawn(restorePlayer, player)
	end))
	table.insert(connections, Players.PlayerRemoving:Connect(function(player)
		plantingBusy[player] = nil
		restoring[player] = nil
		pendingRecovery[player] = nil
		recoveryScheduled[player] = nil
	end))

	Net.register("PlantSeed", {
		args = { Net.t.string(100), Net.t.vector3 },
		rate = Config.RateLimits.PlantSeed,
		handler = function(player: Player, seedId: string, position: Vector3)
			processPlant(player, seedId, position, false)
		end,
	})

	for _, player in ipairs(Players:GetPlayers()) do
		task.spawn(restorePlayer, player)
	end
end

function PlantingService.start()
	-- Planting is request-driven; persisted records restore after player profile and plot are ready.
end

PlantingService._test = {
	-- Isolated Edit-mode fixture setup: creates only the server-owned holder folder.
	-- Does not register remotes or attach lifecycle signals; Main owns normal startup.
	prepareForTests = function()
		if plantedFolder == nil or plantedFolder.Parent == nil then
			plantedFolder = createPlantedFolder()
		end
	end,
	process = function(player: any, seedId: string, position: Vector3): (boolean, string, any?)
		return processPlant(player, seedId, position, true)
	end,
	normalizeMutations = normalizeMutations,
	setDataProvider = function(provider: (player: any) -> any?)
		dataProvider = provider
	end,
	setPlotProvider = function(provider: any?)
		if provider == nil then
			plotProvider = {
				getPlotId = function(player: any)
					return PlotService.getPlotId(player)
				end,
				isOwner = function(player: any, plotId: string)
					return PlotService.isOwner(player, plotId)
				end,
				getPlotModel = function(player: any)
					return PlotService.getPlotModel(player)
				end,
			}
		else
			plotProvider = provider
		end
	end,
	setReachOverride = function(value: number?)
		reachOverride = value
	end,
	setBranchModelBuilder = function(builder: ((seedSpecimen: any) -> Model?)?)
		branchModelBuilder = builder
	end,
	getPlotCapacity = getPlotCapacity,
	recoverWateringRecords = recoverWateringRecords,
	reset = function()
		table.clear(plantingBusy)
		table.clear(plantedModelsById)
		table.clear(restoring)
		table.clear(pendingRecovery)
		table.clear(recoveryScheduled)
		reachOverride = nil
		branchModelBuilder = nil
		dataProvider = function(player: Player)
			return Data.get(player)
		end
		plotProvider = {
			getPlotId = function(player: any)
				return PlotService.getPlotId(player)
			end,
			isOwner = function(player: any, plotId: string)
				return PlotService.isOwner(player, plotId)
			end,
			getPlotModel = function(player: any)
				return PlotService.getPlotModel(player)
			end,
		}
		warnedMissingReach = false
		warnedMissingTemplates = false
		warnedMissingBranchAdapter = false
	end,
	teardown = function()
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
		table.clear(connections)
		started = false
	end,
}

return PlantingService
```
