--!strict
-- Every tunable number lives here. Design authority: Nugget Concept Master Guide v1.4.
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
			"Mossroot Glade",
			"Emberleaf Woods",
			"Sunscar Dunes",
			"Glimmervault",
			"Moonwhisper Grove",
			"Seraph Haven",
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
		DestroyTree = { count = 2, per = 1 },
		PlacePedestal = { count = 4, per = 1 },
		RemovePedestal = { count = 4, per = 1 },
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
		ProfileVersion = 2,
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
		MaxPlotExpansions = 10, -- D27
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
		-- Coin pack prices are decided; the coins each one grants are still OPEN (D52), so no amount is set.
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