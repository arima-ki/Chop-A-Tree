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

	-- D49 mutation income matrix. Celestial remains Colossal-only and is not an ordinary seed mutation.
	Mutations = {
		IncomeMultiplierByRarity = {
			Windborne = { Common = 1.5, Uncommon = 1.55, Rare = 1.6, Legendary = 1.65, Mythical = 1.7, Secret = 1.75 },
			Gilded = { Common = 2, Uncommon = 2.1, Rare = 2.2, Legendary = 2.3, Mythical = 2.4, Secret = 2.5 },
			Stormbark = { Common = 3, Uncommon = 3.2, Rare = 3.4, Legendary = 3.6, Mythical = 3.8, Secret = 4 },
			Crimson = { Common = 4, Uncommon = 4.3, Rare = 4.6, Legendary = 4.9, Mythical = 5.2, Secret = 5.5 },
			Notorious = { Common = 1.25, Uncommon = 1.3, Rare = 1.35, Legendary = 1.4, Mythical = 1.45, Secret = 1.5 },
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