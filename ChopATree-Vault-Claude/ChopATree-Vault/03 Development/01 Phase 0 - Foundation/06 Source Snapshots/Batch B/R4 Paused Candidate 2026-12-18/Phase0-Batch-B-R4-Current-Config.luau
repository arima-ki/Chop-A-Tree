--!strict
-- Centralized project tuning; Master Guide v1.3 is the current design authority.
-- Change approved tuning here only; do not tune values inline.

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

	-- Hub Data & Remotes section 3: calls allowed per `per` seconds, per player, per remote.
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
		PlaceTotem = { count = 4, per = 1 },
		PromptProduct = { count = 1, per = 2 },
		ClaimGoal = { count = 1, per = 1 },
	},

	Data = {
		StoreName = "P0_PlayerProfiles_BatchB_20261218_R4",
		KeyPrefix = "P0B_R4_Player_",
		ProfileVersion = 2,
		MaxPurchaseHistory = 200, -- recent PurchaseIds kept in the profile
		SaveConfirmTimeoutSeconds = 20,
		-- In Studio the in-memory mock store is used unless this is true (needs published place + API access).
		UseLiveStoreInStudio = false,
		-- Isolated Phase 0 Batch B2 R4 profile-contention/shutdown test.
		BatchBTest = {
			PlaceId = 122381743902063,
			UniverseId = 10787052135,
			OwnerUserId = 1692466097,
			StoreName = "P0_PlayerProfiles_BatchB_20261218_R4",
			KeyPrefix = "P0B_R4_Player_",
			ObserverUserId = 1673651023,
			PreserveProfileForShutdownTest = true, -- Test-only: defer the first owner departure to ProfileStore BindToClose.
		},
		-- Hub Data & Remotes section 2: starting values of a new profile.
		Start = {
			coins = 0,
			axeTier = 1, -- 1-6
			stationTier = 1, -- 1-5
			runMultiplierLevel = 0, -- 0-8
			sp = 0,
		},
	},

	-- Hub Data & Remotes section 4. productId 0 = "to be created" in Creator Hub; filled in before Phase 3.
	Products = {
		SPEED_2X = { type = "Speed", robux = 20, productId = 0, tier = 2 },
		SPEED_4X = { type = "Speed", robux = 50, productId = 0, tier = 4 },
		SPEED_6X = { type = "Speed", robux = 100, productId = 0, tier = 6 },
		SPEED_8X = { type = "Speed", robux = 200, productId = 0, tier = 8 },
		COINS_30K = { type = "Coin", robux = 50, productId = 0, coins = 30000 },
		COINS_100K = { type = "Coin", robux = 200, productId = 0, coins = 100000 },
		-- Studio-only product used by the Phase 0 receipt tests. Never mapped on a live server.
		TEST = { type = "Test", robux = 0, productId = -1, testOnly = true },
	},

	-- Hub Data & Remotes section 6. Limit is 120 + 20 x CCU requests per minute: log aggregates, never ticks.
	Analytics = {
		WindowSeconds = 60,
		BaseBudget = 120,
		PerPlayerBudget = 20,
		CustomEvents = {
			-- Master Guide v1.3 §7.6: approved production event names.
			"TreeFelled", "StumpDropped", "StumpStolen", "StumpDelivered", "BatHit", "Flung",
			"SpectacleSpawned", "SpectacleFelled", "WeatherStruck", "WeatherPlanted",
			"SpecimenPlanted", "IndexTreeDiscovery", "IndexPetDiscovery", "ShopOpened",
			"ProductPrompted", "ProductGranted", "BoostActivated", "BoostExpired", "GoalClaimed",
		},
	},
}

return deepFreeze(Config)