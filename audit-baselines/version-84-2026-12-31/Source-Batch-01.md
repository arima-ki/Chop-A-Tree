# Version 84 Source Snapshot — Batch 01

Place: `ChopATree_Phase0_Test`  
PlaceId: `122381743902063`  
UniverseId: `10787052135`  
Version: `84`  
Captured from Rustudio Edit DataModel on 2026-12-31. This archive preserves the source read-back. Code fences contain source with line-number prefixes removed. No place mutation was performed during capture.


## ReplicatedStorage.Shared.Config (ModuleScript)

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


## ServerScriptService.Server.Packages.ProfileStore (ModuleScript)

```luau
--[[
MAD STUDIO (by loleris)

-[ProfileStore]---------------------------------------

	Periodic DataStore saving solution with session locking
	
	WARNINGS FOR "Profile.Data" VALUES:
	 	! Do not create numeric tables with gaps - attempting to store such tables will result in an error.
		! Do not create mixed tables (some values indexed by number and others by a string key)
			- only numerically indexed  data will be stored.
		! Do not index tables by anything other than numbers and strings.
		! Do not reference Roblox Instances
		! Do not reference userdata (Vector3, Color3, CFrame...) - Serialize userdata before referencing
		! Do not reference functions
		
	Members:
	
		ProfileStore.IsClosing          [bool]
			-- Set to true after a game:BindToClose() trigger
			
		ProfileStore.IsCriticalState    [bool]
			-- Set to true when ProfileStore experiences too many consecutive errors
		
		ProfileStore.OnError            [Signal] (message, store_name, profile_key)
			-- Most ProfileStore errors will be caught and passed to this signal
			
		ProfileStore.OnOverwrite        [Signal] (store_name, profile_key)
			-- Triggered when a DataStore key was likely used to store data that wasn't
			a ProfileStore profile or the ProfileStore structure was invalidly manually
			altered for that DataStore key
			
		ProfileStore.OnCriticalToggle   [Signal] (is_critical)
			-- Triggered when ProfileStore experiences too many consecutive errors
		
		ProfileStore.DataStoreState     [string] ("NotReady", "NoInternet", "NoAccess", "Access")
			-- This value resembles ProfileStore's access to the DataStore; The value starts
			as "NotReady" and will eventually change to one of the other 3 possible values.
	
	Functions:
	
		ProfileStore.New(store_name, template?) --> [ProfileStore]
			store_name   [string] -- DataStore name
			template     [table] or nil -- Profiles will default to given table (hard-copy) when no data was saved previously
			
		ProfileStore.SetConstant(name, value)
			name    [string]
			value   [number]
				
	Members [ProfileStore]:
	
		ProfileStore.Mock   [ProfileStore]
			-- Reflection of ProfileStore methods, but the methods will now query a mock
			DataStore with no relation to the real DataStore
			
		ProfileStore.Name   [string]
		
	Methods [ProfileStore]:
	
		ProfileStore:StartSessionAsync(profile_key, params?) --> [Profile] or nil
			profile_key [string] -- DataStore key
			params      nil or [table]: -- Custom params; E.g. {Steal = true}
				{
					Steal = true, -- Pass this to disregard an existing session lock
					Cancel = fn() -> (boolean), -- Pass this to create a request cancel condition.
						-- If the cancel function returns true, ProfileStore will stop trying to
						-- start the session and return nil
				}
			
		ProfileStore:MessageAsync(profile_key, message) --> is_success [bool]
			profile_key [string] -- DataStore key
			message     [table] -- Data to be messaged to the profile
			
		ProfileStore:GetAsync(profile_key, version?) --> [Profile] or nil
			-- Reads a profile without starting a session - will not autosave
			profile_key   [string] -- DataStore key
			version       nil or [string] -- DataStore key version

		ProfileStore:VersionQuery(profile_key, sort_direction?, min_date?, max_date?) --> [VersionQuery]
			profile_key      [string]
			sort_direction   nil or [Enum.SortDirection]
			min_date         nil or [DateTime]
			max_date         nil or [DateTime]
			
		ProfileStore:RemoveAsync(profile_key) --> is_success [bool]
			-- Completely removes profile data from the DataStore / mock DataStore with no way to recover it.

	Methods [VersionQuery]:

		VersionQuery:NextAsync() --> [Profile] or nil -- (Yields)
			-- Returned profile is similar to profiles returned by ProfileStore:GetAsync()
		
	Members [Profile]:
	
		Profile.Data               [table]
			-- When the profile is active changes to this table are guaranteed to be saved
		Profile.LastSavedData      [table] (Read-only)
			-- Last snapshot of "Profile.Data" that has been successfully saved to the DataStore;
			Useful for proper developer product purchase receipt handling
		
		Profile.FirstSessionTime   [number] (Read-only)
			-- os.time() timestamp of the first profile session
			
		Profile.SessionLoadCount   [number] (Read-only) -- Amount of times a session was started for this profile
			
		Profile.Session            [table] (Read-only) {PlaceId = number, JobId = string} / nil
			-- Set to a table if this profile is in use by a server; nil if released

		Profile.RobloxMetaData     [table] -- Writable table that gets saved automatically and once the profile is released
		Profile.UserIds            [table] -- (Read-only) -- {user_id [number], ...} -- User ids associated with this profile

		Profile.KeyInfo            [DataStoreKeyInfo] -- Changes before OnAfterSave signal
		
		Profile.OnSave             [Signal] ()
			-- Triggered right before changes to Profile.Data are saved to the DataStore
			
		Profile.OnLastSave         [Signal] (reason [string]: "Manual", "External", "Shutdown")
			-- Triggered right before changes to Profile.Data are saved to the DataStore
			for the last time; A reason is provided for the last save:
				- "Manual"   - Profile:EndSession() was called
				- "Shutdown" - The server that has ownership of this profile is shutting down
				- "External" - Another server has started a session for this profile
			Note that this event will not trigger for when a profile session is ended by
			another server trying to take ownership of the session - this is impossible to
			do without compromising on ProfileStore's speed.
			
		Profile.OnSessionEnd       [Signal] ()
			-- Triggered when the profile session is terminated on this server
		
		Profile.OnAfterSave        [Signal] (last_saved_data)
			-- Triggered after a successful save
			last_saved_data [table] -- Profile.LastSavedData
			
		Profile.ProfileStore       [ProfileStore] -- ProfileStore object this profile belongs to
		Profile.Key                [string] -- DataStore key
		
	Methods [Profile]:
	
		Profile:IsActive() --> [bool] -- If "true" is returned, changes to Profile.Data are guaranteed to save;
			This guarantee is only valid until code yields (e.g. task.wait() is used).
			
		Profile:Reconcile() -- Fills in missing (nil) [string_key] = [value] pairs to the Profile.Data structure
			from the "template" argument that was passed to "ProfileStore.New()"
			
		Profile:EndSession() -- Call after the server has finished working with this profile
			e.g., after the player leaves (Profile object will become inactive)

		Profile:AddUserId(user_id) -- Associates user_id with profile (GDPR compliance)
			user_id   [number]

		Profile:RemoveUserId(user_id) -- Removes user_id association with profile (safe function)
			user_id   [number]
			
		Profile:MessageHandler(fn) -- Sets a message handler for this profile
			fn [function] (message [table], processed [function]())
			-- The handler function receives a message table and a callback function;
			The callback function is to be called when a message has been processed
			- this will discard the message from the profile message cache; If the
			callback function is not called, other message handlers will also be triggered
			with unprocessed message data.
			
		Profile:Save() -- If the profile session is still active makes an UpdateAsync call
			to the DataStore to immediately save profile data

		Profile:SetAsync() -- Forcefully saves changes to the profile; Only for profiles
			loaded with ProfileStore:GetAsync() or ProfileStore:VersionQuery()
		
--]]

local AUTO_SAVE_PERIOD = 300 -- (Seconds) Time between when changes to a profile are saved to the DataStore
local LOAD_REPEAT_PERIOD = 10 -- (Seconds) Time between successive profile reads when handling a session conflict
local FIRST_LOAD_REPEAT = 5 -- (Seconds) Time between first and second profile read when handling a session conflict
local SESSION_STEAL = 40 -- (Seconds) Time until a session conflict is resolved with the waiting server stealing the session
local ASSUME_DEAD = 630 -- (Seconds) If a profile hasn't had updates for this long, quickly assume an active session belongs to a crashed server
local START_SESSION_TIMEOUT = 120 -- (Seconds) If a session can't be started for a profile for this long, stop repeating calls to the DataStore

local CRITICAL_STATE_ERROR_COUNT = 5 -- Assume critical state if this many issues happen in a short amount of time
local CRITICAL_STATE_ERROR_EXPIRE = 120 -- (Seconds) Individual issue expiration
local CRITICAL_STATE_EXPIRE = 120 -- (Seconds) Critical state expiration

local MAX_MESSAGE_QUEUE = 1000 -- Max messages saved in a profile that were sent using "ProfileStore:MessageAsync()"

----- Dependencies -----

-- local Util = require(game.ReplicatedStorage.Shared.Util)
-- local Signal = Util.Signal

local Signal do

	local FreeRunnerThread

	--[[
		Yield-safe coroutine reusing by stravant;
		Sources:
		https://devforum.roblox.com/t/lua-signal-class-comparison-optimal-goodsignal-class/1387063
		https://gist.github.com/stravant/b75a322e0919d60dde8a0316d1f09d2f
	--]]

	local function AcquireRunnerThreadAndCallEventHandler(fn, ...)
		local acquired_runner_thread = FreeRunnerThread
		FreeRunnerThread = nil
		fn(...)
		-- The handler finished running, this runner thread is free again.
		FreeRunnerThread = acquired_runner_thread
	end

	local function RunEventHandlerInFreeThread(...)
		AcquireRunnerThreadAndCallEventHandler(...)
		while true do
			AcquireRunnerThreadAndCallEventHandler(coroutine.yield())
		end
	end

	local Connection = {}
	Connection.__index = Connection

	local SignalClass = {}
	SignalClass.__index = SignalClass

	function Connection:Disconnect()

		if self.is_connected == false then
			return
		end

		local signal = self.signal
		self.is_connected = false
		signal.listener_count -= 1

		if signal.head == self then
			signal.head = self.next
		else
			local prev = signal.head
			while prev ~= nil and prev.next ~= self do
				prev = prev.next
			end
			if prev ~= nil then
				prev.next = self.next
			end
		end

	end

	function SignalClass.New()

		local self = {
			head = nil,
			listener_count = 0,
		}
		setmetatable(self, SignalClass)

		return self

	end

	function SignalClass:Connect(listener: (...any) -> ())

		if type(listener) ~= "function" then
			error(`[{script.Name}]: \"listener\" must be a function; Received {typeof(listener)}`)
		end

		local connection = {
			listener = listener,
			signal = self,
			next = self.head,
			is_connected = true,
		}
		setmetatable(connection, Connection)

		self.head = connection
		self.listener_count += 1

		return connection

	end

	function SignalClass:GetListenerCount(): number
		return self.listener_count
	end

	function SignalClass:Fire(...)
		local item = self.head
		while item ~= nil do
			if item.is_connected == true then
				if not FreeRunnerThread then
					FreeRunnerThread = coroutine.create(RunEventHandlerInFreeThread)
				end
				task.spawn(FreeRunnerThread, item.listener, ...)
			end
			item = item.next
		end
	end

	function SignalClass:Wait()
		local co = coroutine.running()
		local connection
		connection = self:Connect(function(...)
			connection:Disconnect()
			task.spawn(co, ...)
		end)
		return coroutine.yield()
	end

	Signal = table.freeze({
		New = SignalClass.New,
	})

end

----- Private -----

local ActiveSessionCheck = {} -- {[session_token] = profile, ...}
local AutoSaveList = {} -- {profile, ...} -- Loaded profile table which will be circularly auto-saved
local IssueQueue = {} -- {issue_time, ...}

local DataStoreService = game:GetService("DataStoreService")
local MessagingService = game:GetService("MessagingService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")

local PlaceId = game.PlaceId
local JobId = game.JobId

local AutoSaveIndex = 1 -- Next profile to auto save
local LastAutoSave = os.clock()

local LoadIndex = 0

local ActiveProfileLoadJobs = 0 -- Number of active threads that are loading in profiles
local ActiveProfileSaveJobs = 0 -- Number of active threads that are saving profiles

local CriticalStateStart = 0 -- os.clock()

local IsStudio = RunService:IsStudio()
local DataStoreState: "NotReady" | "NoInternet" | "NoAccess" | "Access" = "NotReady"

local MockStore = {}
local UserMockStore = {}
local MockFlag = false

local OnError = Signal.New() -- (message, store_name, profile_key)
local OnOverwrite = Signal.New() -- (store_name, profile_key)

local UpdateQueue = { -- For stability sake, we won't do UpdateAsync calls for the same key until all previous calls finish
	--[[
		[session_token] = {
			coroutine, ...
		},
		...
	--]]
}

local function WaitInUpdateQueue(session_token) --> next_in_queue()

	local is_first = false

	if UpdateQueue[session_token] == nil then
		is_first = true
		UpdateQueue[session_token] = {}
	end

	local queue = UpdateQueue[session_token]

	if is_first == false then
		table.insert(queue, coroutine.running())
		coroutine.yield()
	end

	return function()
		local next_co = table.remove(queue, 1)
		if next_co ~= nil then
			coroutine.resume(next_co)
		else
			UpdateQueue[session_token] = nil
		end
	end

end

local function SessionToken(store_name, profile_key, is_mock)

	local session_token = "L_" -- Live

	if is_mock == true then
		session_token = "U_" -- User mock
	elseif DataStoreState ~= "Access" then
		session_token = "M_" -- Mock, cause no DataStore access
	end

	session_token ..= store_name .. "\0" .. profile_key

	return session_token

end

local function DeepCopyTable(t)
	local copy = {}
	for key, value in pairs(t) do
		if type(value) == "table" then
			copy[key] = DeepCopyTable(value)
		else
			copy[key] = value
		end
	end
	return copy
end

local function ReconcileTable(target, template)
	for k, v in pairs(template) do
		if type(k) == "string" then -- Only string keys will be reconciled
			if target[k] == nil then
				if type(v) == "table" then
					target[k] = DeepCopyTable(v)
				else
					target[k] = v
				end
			elseif type(target[k]) == "table" and type(v) == "table" then
				ReconcileTable(target[k], v)
			end
		end
	end
end

local function RegisterError(error_message, store_name, profile_key) -- Called when a DataStore API call errors
	warn(`[{script.Name}]: DataStore API error (STORE:{store_name}; KEY:{profile_key}) - {tostring(error_message)}`)
	table.insert(IssueQueue, os.clock()) -- Adding issue time to queue
	OnError:Fire(tostring(error_message), store_name, profile_key)
end

local function RegisterOverwrite(store_name, profile_key) -- Called when a corrupted profile is loaded
	warn(`[{script.Name}]: Invalid profile was overwritten (STORE:{store_name}; KEY:{profile_key})`)
	OnOverwrite:Fire(store_name, profile_key)
end

local function NewMockDataStoreKeyInfo(params)

	local version_id_string = tostring(params.VersionId or 0)
	local meta_data = params.MetaData or {}
	local user_ids = params.UserIds or {}

	return {
		CreatedTime = params.CreatedTime,
		UpdatedTime = params.UpdatedTime,
		Version = string.rep("0", 16) .. "."
			.. string.rep("0", 10 - string.len(version_id_string)) .. version_id_string
			.. "." .. string.rep("0", 16) .. "." .. "01",

		GetMetadata = function()
			return DeepCopyTable(meta_data)
		end,

		GetUserIds = function()
			return DeepCopyTable(user_ids)
		end,
	}

end

local function MockUpdateAsync(mock_data_store, profile_store_name, key, transform_function, is_get_call) --> loaded_data, key_info

	local profile_store = mock_data_store[profile_store_name]

	if profile_store == nil then
		profile_store = {}
		mock_data_store[profile_store_name] = profile_store
	end

	local epoch_time = math.floor(os.time() * 1000)
	local mock_entry = profile_store[key]
	local mock_entry_was_nil = false

	if mock_entry == nil then
		mock_entry_was_nil = true
		if is_get_call ~= true then
			mock_entry = {
				Data = nil,
				CreatedTime = epoch_time,
				UpdatedTime = epoch_time,
				VersionId = 0,
				UserIds = {},
				MetaData = {},
			}
			profile_store[key] = mock_entry
		end
	end

	local mock_key_info = mock_entry_was_nil == false and NewMockDataStoreKeyInfo(mock_entry) or nil

	local transform, user_ids, roblox_meta_data = transform_function(mock_entry and mock_entry.Data, mock_key_info)

	if transform == nil then
		return nil
	else
		if mock_entry ~= nil and is_get_call ~= true then
			mock_entry.Data = DeepCopyTable(transform)
			mock_entry.UserIds = DeepCopyTable(user_ids or {})
			mock_entry.MetaData = DeepCopyTable(roblox_meta_data or {})
			mock_entry.VersionId += 1
			mock_entry.UpdatedTime = epoch_time
		end

		return DeepCopyTable(transform), mock_entry ~= nil and NewMockDataStoreKeyInfo(mock_entry) or nil
	end

end

local function UpdateAsync(profile_store, profile_key, transform_params, is_user_mock, is_get_call, version) --> loaded_data, key_info
	--transform_params = {
	--	ExistingProfileHandle = function(latest_data),
	--	MissingProfileHandle = function(latest_data),
	--	EditProfile = function(latest_data),
	--}

	local loaded_data, key_info
	
	local next_in_queue = WaitInUpdateQueue(SessionToken(profile_store.Name, profile_key, is_user_mock))

	local success = true

	local success, error_message = pcall(function()
		local transform_function = function(latest_data)

			local missing_profile = false
			local overwritten = false
			local global_updates = {0, {}}

			if latest_data == nil then

				missing_profile = true

			elseif type(latest_data) ~= "table" then

				missing_profile = true
				overwritten = true

			else

				if type(latest_data.Data) == "table" and type(latest_data.MetaData) == "table" and type(latest_data.GlobalUpdates) == "table" then

					-- Regular profile structure detected:

					latest_data.WasOverwritten = false -- Must be set to false if set previously
					global_updates = latest_data.GlobalUpdates

					if transform_params.ExistingProfileHandle ~= nil then
						transform_params.ExistingProfileHandle(latest_data)
					end

				elseif latest_data.Data == nil and latest_data.MetaData == nil and type(latest_data.GlobalUpdates) == "table" then

					-- Regular structure not detected, but GlobalUpdate data exists:

					latest_data.WasOverwritten = false -- Must be set to false if set previously
					global_updates = latest_data.GlobalUpdates or global_updates
					missing_profile = true

				else

					missing_profile = true
					overwritten = true

				end

			end

			-- Profile was not created or corrupted and no GlobalUpdate data exists:
			if missing_profile == true then
				latest_data = {
					-- Data = nil,
					-- MetaData = nil,
					GlobalUpdates = global_updates,
				}
				if transform_params.MissingProfileHandle ~= nil then
					transform_params.MissingProfileHandle(latest_data)
				end
			end

			-- Editing profile:
			if transform_params.EditProfile ~= nil then
				transform_params.EditProfile(latest_data)
			end

			-- Invalid data handling (Silently override with empty profile)
			if overwritten == true then
				latest_data.WasOverwritten = true -- Temporary tag that will be removed on first save
			end

			return latest_data, latest_data.UserIds, latest_data.RobloxMetaData
		end

		if is_user_mock == true then -- Used when the profile is accessed through ProfileStore.Mock

			loaded_data, key_info = MockUpdateAsync(UserMockStore, profile_store.Name, profile_key, transform_function, is_get_call)
			task.wait() -- Simulate API call yield

		elseif DataStoreState ~= "Access" then -- Used when API access is disabled

			loaded_data, key_info = MockUpdateAsync(MockStore, profile_store.Name, profile_key, transform_function, is_get_call)
			task.wait() -- Simulate API call yield

		else

			if is_get_call == true then

				if version ~= nil then

					local success, error_message = pcall(function()
						loaded_data, key_info = profile_store.data_store:GetVersionAsync(profile_key, version)
					end)

					if success == false and type(error_message) == "string" and string.find(error_message, "not valid") ~= nil then
						warn(`[{script.Name}]: Passed version argument is not valid; Traceback:\n` .. debug.traceback())
					end

				else

					loaded_data, key_info = profile_store.data_store:GetAsync(profile_key)

				end

				loaded_data = transform_function(loaded_data)

			else

				loaded_data, key_info = profile_store.data_store:UpdateAsync(profile_key, transform_function)

			end

		end

	end)

	next_in_queue()

	if success == true and type(loaded_data) == "table" then
		-- Invalid data handling:
		if loaded_data.WasOverwritten == true and is_get_call ~= true then
			RegisterOverwrite(
				profile_store.Name,
				profile_key
			)
		end
		-- Return loaded_data:
		return loaded_data, key_info
	else
		-- Error handling:
		RegisterError(
			error_message or "Undefined error",
			profile_store.Name,
			profile_key
		)
		-- Return nothing:
		return nil
	end

end

local function IsThisSession(session_tag)
	return session_tag[1] == PlaceId and session_tag[2] == JobId
end

local function ReadMockFlag(): boolean
	local is_mock = MockFlag
	MockFlag = false
	return is_mock
end

local function WaitForStoreReady(profile_store)
	while profile_store.is_ready == false do
		task.wait()
	end
end

local function AddProfileToAutoSave(profile)

	ActiveSessionCheck[profile.session_token] = profile

	-- Add at AutoSaveIndex and move AutoSaveIndex right:

	table.insert(AutoSaveList, AutoSaveIndex, profile)

	if #AutoSaveList > 1 then
		AutoSaveIndex = AutoSaveIndex + 1
	elseif #AutoSaveList == 1 then
		-- First profile created - make sure it doesn't get immediately auto saved:
		LastAutoSave = os.clock()
	end

end

local function RemoveProfileFromAutoSave(profile)

	ActiveSessionCheck[profile.session_token] = nil

	local auto_save_index = table.find(AutoSaveList, profile)

	if auto_save_index ~= nil then
		table.remove(AutoSaveList, auto_save_index)
		if auto_save_index < AutoSaveIndex then
			AutoSaveIndex = AutoSaveIndex - 1 -- Table contents were moved left before AutoSaveIndex so move AutoSaveIndex left as well
		end
		if AutoSaveList[AutoSaveIndex] == nil then -- AutoSaveIndex was at the end of the AutoSaveList - reset to 1
			AutoSaveIndex = 1
		end
	end

end

local function SaveProfileAsync(profile, is_ending_session, is_overwriting, last_save_reason)

	if type(profile.Data) ~= "table" then
		error(`[{script.Name}]: Developer code likely set "Profile.Data" to a non-table value! (STORE:{profile.ProfileStore.Name}; KEY:{profile.Key})`)
	end

	profile.OnSave:Fire()
	if is_ending_session == true then
		profile.OnLastSave:Fire(last_save_reason or "Manual")
	end

	if is_ending_session == true and is_overwriting ~= true then
		if profile.roblox_message_subscription ~= nil then
			profile.roblox_message_subscription:Disconnect()
		end
		RemoveProfileFromAutoSave(profile)
		profile.OnSessionEnd:Fire()
	end

	ActiveProfileSaveJobs = ActiveProfileSaveJobs + 1

	-- Compare "SessionLoadCount" when writing to profile to prevent a rare case of repeat last save when the profile is loaded on the same server again

	local repeat_save_flag = true -- Released Profile save calls have to repeat until they succeed
	local exp_backoff = 1

	while repeat_save_flag == true do

		if is_ending_session ~= true then
			repeat_save_flag = false
		end

		local loaded_data, key_info = UpdateAsync(
			profile.ProfileStore,
			profile.Key,
			{
				ExistingProfileHandle = nil,
				MissingProfileHandle = nil,
				EditProfile = function(latest_data)
					
					-- Check if this session still owns the profile:

					local session_owns_profile = false

					if is_overwriting ~= true then

						local active_session = latest_data.MetaData.ActiveSession
						local session_load_count = latest_data.MetaData.SessionLoadCount

						if type(active_session) == "table" then
							session_owns_profile = IsThisSession(active_session) and session_load_count == profile.load_index
						end

					else
						session_owns_profile = true
					end

					-- We may only edit the profile if this server has ownership of the profile:

					if session_owns_profile == true then

						-- Clear processed updates (messages):

						local locked_updates = profile.locked_global_updates -- [index] = true, ...
						local active_updates = latest_data.GlobalUpdates[2]
						-- ProfileService module format: {{update_id, version_id, update_locked, update_data}, ...}
						-- ProfileStore module format: {{update_id, update_data}, ...}

						if next(locked_updates) ~= nil then
							local i = 1
							while i <= #active_updates do
								local update = active_updates[i]
								if locked_updates[update[1]] == true then
									table.remove(active_updates, i)
								else
									i += 1
								end
							end
						end

						-- Save profile data:

						latest_data.Data = profile.Data
						latest_data.RobloxMetaData = profile.RobloxMetaData
						latest_data.UserIds = profile.UserIds

						if is_overwriting ~= true then

							latest_data.MetaData.LastUpdate = os.time()

							if is_ending_session == true then
								latest_data.MetaData.ActiveSession = nil
							end

						else

							latest_data.MetaData.ActiveSession = nil
							latest_data.MetaData.ForceLoadSession = nil

						end

					end

				end,
			},
			profile.is_mock
		)

		if loaded_data ~= nil and key_info ~= nil then

			if is_overwriting == true then
				break
			end
			
			repeat_save_flag = false
			
			local active_session = loaded_data.MetaData.ActiveSession
			local session_load_count = loaded_data.MetaData.SessionLoadCount
			local session_owns_profile = false

			if type(active_session) == "table" then
				session_owns_profile = IsThisSession(active_session) and session_load_count == profile.load_index
			end
			
			local force_load_session = loaded_data.MetaData.ForceLoadSession
			local force_load_pending = false
			if type(force_load_session) == "table" then
				force_load_pending = not IsThisSession(force_load_session)
			end
			
			local is_active = profile:IsActive()
			
			-- If another server is trying to start a session for this profile - end the session:

			if force_load_pending == true and session_owns_profile == true then
				if is_active == true then
					SaveProfileAsync(profile, true, false, "External")
				end
				break
			end
			
			-- Clearing processed update list / Detecting new updates:

			local locked_updates = profile.locked_global_updates -- [index] = true, ...
			local received_updates = profile.received_global_updates -- [index] = true, ...
			local active_updates = loaded_data.GlobalUpdates[2]

			local new_updates = {} -- {}, ...
			local still_pending = {} -- [index] = true, ...

			for _, update in ipairs(active_updates) do
				if locked_updates[update[1]] == true then
					still_pending[update[1]] = true
				elseif received_updates[update[1]] ~= true then
					received_updates[update[1]] = true
					table.insert(new_updates, update)
				end
			end

			for index in pairs(locked_updates) do
				if still_pending[index] ~= true then
					locked_updates[index] = nil
				end
			end

			-- Updating profile values:

			profile.KeyInfo = key_info
			profile.LastSavedData = loaded_data.Data
			profile.global_updates = loaded_data.GlobalUpdates and loaded_data.GlobalUpdates[2] or {}

			if session_owns_profile == true then
				if is_active == true and is_ending_session ~= true then

					-- Processing new global updates (messages):

					for _, update in ipairs(new_updates) do

						local index = update[1]
						local update_data = update[#update] -- Backwards compatibility with ProfileService

						for _, handler in ipairs(profile.message_handlers) do

							local is_processed = false
							local processed_callback = function()
								is_processed = true
								locked_updates[index] = true
							end
							
							local send_update_data = DeepCopyTable(update_data)

							task.spawn(handler, send_update_data, processed_callback)

							if is_processed == true then
								break
							end

						end

					end

				end
			else
				
				if profile.roblox_message_subscription ~= nil then
					profile.roblox_message_subscription:Disconnect()
				end

				if is_active == true then
					RemoveProfileFromAutoSave(profile)
					profile.OnSessionEnd:Fire()
				end

			end

			profile.OnAfterSave:Fire(profile.LastSavedData)

		elseif repeat_save_flag == true then
			
			-- DataStore call likely resulted in an error; Repeat the DataStore call shortly
			task.wait(exp_backoff)
			exp_backoff = math.min(if last_save_reason == "Shutdown" then 8 else 20, exp_backoff * 2)

		end

	end

	ActiveProfileSaveJobs = ActiveProfileSaveJobs - 1

end

----- Public -----

--[[
	Saved profile structure:
	
	{
		Data = {},
		
		MetaData = {
			ProfileCreateTime = 0,
			SessionLoadCount = 0,
			ActiveSession = {place_id, game_job_id, unique_session_id} / nil,
			ForceLoadSession = {place_id, game_job_id} / nil,
			LastUpdate = 0, -- os.time()
			MetaTags = {}, -- Backwards compatibility with ProfileService
		},
		
		RobloxMetaData = {},
		UserIds = {},
		
		GlobalUpdates = {
			update_index,
			{
				{update_index, data}, ...
			},
		},
	}

--]]

export type JSONAcceptable = { JSONAcceptable } | { [string]: JSONAcceptable } | number | string | boolean | buffer

export type Profile<T> = {
	Data: T & JSONAcceptable,
	LastSavedData: T & JSONAcceptable,
	FirstSessionTime: number,
	SessionLoadCount: number,
	Session: {PlaceId: number, JobId: string}?,
	RobloxMetaData: JSONAcceptable,
	UserIds: {number},
	KeyInfo: DataStoreKeyInfo,
	OnSave: {Connect: (self: any, listener: () -> ()) -> ({Disconnect: (self: any) -> ()})},
	OnLastSave: {Connect: (self: any, listener: (reason: "Manual" | "External" | "Shutdown") -> ()) -> ({Disconnect: (self: any) -> ()})},
	OnSessionEnd: {Connect: (self: any, listener: () -> ()) -> ({Disconnect: (self: any) -> ()})},
	OnAfterSave: {Connect: (self: any, listener: (last_saved_data: T & JSONAcceptable) -> ()) -> ({Disconnect: (self: any) -> ()})},
	ProfileStore: JSONAcceptable,
	Key: string,

	IsActive: (self: any) -> (boolean),
	Reconcile: (self: any) -> (),
	EndSession: (self: any) -> (),
	AddUserId: (self: any, user_id: number) -> (),
	RemoveUserId: (self: any, user_id: number) -> (),
	MessageHandler: (self: any, fn: (message: JSONAcceptable, processed: () -> ()) -> ()) -> (),
	Save: (self: any) -> (),
	SetAsync: (self: any) -> (),
}

export type VersionQuery<T> = {
	NextAsync: (self: any) -> (Profile<T>?),
}

type ProfileStoreStandard<T> = {
	Name: string,
	StartSessionAsync: (self: any, profile_key: string, params: {Steal: boolean?}) -> (Profile<T>?),
	MessageAsync: (self: any, profile_key: string, message: JSONAcceptable) -> (boolean),
	GetAsync: (self: any, profile_key: string, version: string?) -> (Profile<T>?),
	VersionQuery: (self: any, profile_key: string, sort_direction: Enum.SortDirection?, min_date: DateTime | number | nil, max_date: DateTime | number | nil) -> (VersionQuery<T>),
	RemoveAsync: (self: any, profile_key: string) -> (boolean),
}

export type ProfileStore<T> = {
	Mock: ProfileStoreStandard<T>,
} & ProfileStoreStandard<T>

type ConstantName = "AUTO_SAVE_PERIOD" | "LOAD_REPEAT_PERIOD" | "FIRST_LOAD_REPEAT" | "SESSION_STEAL"
| "ASSUME_DEAD" | "START_SESSION_TIMEOUT" | "CRITICAL_STATE_ERROR_COUNT" | "CRITICAL_STATE_ERROR_EXPIRE"
| "CRITICAL_STATE_EXPIRE" | "MAX_MESSAGE_QUEUE"

export type ProfileStoreModule = {
	IsClosing: boolean,
	IsCriticalState: boolean,
	OnError: {Connect: (self: any, listener: (message: string, store_name: string, profile_key: string) -> ()) -> ({Disconnect: (self: any) -> ()})},
	OnOverwrite: {Connect: (self: any, listener: (store_name: string, profile_key: string) -> ()) -> ({Disconnect: (self: any) -> ()})},
	OnCriticalToggle: {Connect: (self: any, listener: (is_critical: boolean) -> ()) -> ({Disconnect: (self: any) -> ()})},
	DataStoreState: "NotReady" | "NoInternet" | "NoAccess" | "Access",
	New: <T>(store_name: string, template: (T & JSONAcceptable)?) -> (ProfileStore<T>),
	SetConstant: (name: ConstantName, value: number) -> ()
}

local Profile = {}
Profile.__index = Profile

function Profile.New(raw_data, key_info, profile_store, key, is_mock, session_token)

	local data = raw_data.Data or {}
	local session = raw_data.MetaData and raw_data.MetaData.ActiveSession or nil

	local global_updates = raw_data.GlobalUpdates and raw_data.GlobalUpdates[2] or {}
	local received_global_updates = {}

	for _, update in ipairs(global_updates) do
		received_global_updates[update[1]] = true
	end

	local self = {

		Data = data,
		LastSavedData = DeepCopyTable(data),

		FirstSessionTime = raw_data.MetaData and raw_data.MetaData.ProfileCreateTime or 0,
		SessionLoadCount = raw_data.MetaData and raw_data.MetaData.SessionLoadCount or 0,
		Session = session and {PlaceId = session[1], JobId = session[2]},

		RobloxMetaData = raw_data.RobloxMetaData or {},
		UserIds = raw_data.UserIds or {},
		KeyInfo = key_info,

		OnAfterSave = Signal.New(),
		OnSave = Signal.New(),
		OnLastSave = Signal.New(),
		OnSessionEnd = Signal.New(),

		ProfileStore = profile_store,
		Key = key,

		load_timestamp = os.clock(),
		is_mock = is_mock,
		session_token = session_token or "",
		load_index = raw_data.MetaData and raw_data.MetaData.SessionLoadCount or 0,
		locked_global_updates = {},
		received_global_updates = received_global_updates,
		message_handlers = {},
		global_updates = global_updates,

	}
	setmetatable(self, Profile)

	return self

end

function Profile:IsActive()
	return ActiveSessionCheck[self.session_token] == self
end

function Profile:Reconcile()
	ReconcileTable(self.Data, self.ProfileStore.template)
end

function Profile:EndSession()
	if self:IsActive() == true then
		task.spawn(SaveProfileAsync, self, true, nil, "Manual") -- Call save function in a new thread with release_from_session = true
	end
end

function Profile:AddUserId(user_id) -- Associates user_id with profile (GDPR compliance)

	if type(user_id) ~= "number" or user_id % 1 ~= 0 then
		warn(`[{script.Name}]: Invalid UserId argument for :AddUserId() ({tostring(user_id)}); Traceback:\n` .. debug.traceback())
		return
	end

	if user_id < 0 and self.is_mock ~= true and DataStoreState == "Access" then
		return -- Avoid giving real Roblox APIs negative UserId's
	end

	if table.find(self.UserIds, user_id) == nil then
		table.insert(self.UserIds, user_id)
	end

end

function Profile:RemoveUserId(user_id) -- Removes user_id association with profile (safe function)

	if type(user_id) ~= "number" or user_id % 1 ~= 0 then
		warn(`[{script.Name}]: Invalid UserId argument for :RemoveUserId() ({tostring(user_id)}); Traceback:\n` .. debug.traceback())
		return
	end

	local index = table.find(self.UserIds, user_id)

	if index ~= nil then
		table.remove(self.UserIds, index)
	end

end

function Profile:SetAsync() -- Saves the profile to the DataStore and removes the session lock

	if self.view_mode ~= true then
		error(`[{script.Name}]: :SetAsync() can only be used in view mode`)
	end

	SaveProfileAsync(self, nil, true)

end

function Profile:MessageHandler(fn)

	if type(fn) ~= "function" then
		error(`[{script.Name}]: fn argument is not a function`)
	end

	if self.view_mode ~= true and self:IsActive() ~= true then
		return -- Don't process messages if the profile session was ended
	end

	local locked_updates = self.locked_global_updates
	table.insert(self.message_handlers, fn)

	for _, update in ipairs(self.global_updates) do

		local index = update[1]
		local update_data = update[#update] -- Backwards compatibility with ProfileService

		if locked_updates[index] ~= true then

			local processed_callback = function()
				locked_updates[index] = true
			end
			
			local send_update_data = DeepCopyTable(update_data)

			task.spawn(fn, send_update_data, processed_callback)

		end

	end

end

function Profile:Save()
	
	if self.view_mode == true then
		error(`[{script.Name}]: Can't save profile in view mode; Should you be calling :SetAsync() instead?`)
	end
	
	if self:IsActive() == false then
		warn(`[{script.Name}]: Attempted saving an inactive profile (STORE:{self.ProfileStore.Name}; KEY:{self.Key});`
			.. ` Traceback:\n` .. debug.traceback())
		return
	end
	
	-- Move the profile right behind the auto save index to delay the next auto save for it:
	RemoveProfileFromAutoSave(self)
	AddProfileToAutoSave(self)
	
	-- Perform save in new thread:
	task.spawn(SaveProfileAsync, self)

end

local ProfileStore: ProfileStoreModule = {

	IsClosing = false,
	IsCriticalState = false,
	OnError = OnError, -- (message, store_name, profile_key)
	OnOverwrite = OnOverwrite, -- (store_name, profile_key)
	OnCriticalToggle = Signal.New(), -- (is_critical)
	DataStoreState = "NotReady", -- ("NotReady", "NoInternet", "NoAccess", "Access")

}
ProfileStore.__index = ProfileStore

function ProfileStore.SetConstant(name, value)

	if type(value) ~= "number" then
		error(`[{script.Name}]: Invalid value type`)
	end

	if name == "AUTO_SAVE_PERIOD" then
		AUTO_SAVE_PERIOD = value
	elseif name == "LOAD_REPEAT_PERIOD" then
		LOAD_REPEAT_PERIOD = value
	elseif name == "FIRST_LOAD_REPEAT" then
		FIRST_LOAD_REPEAT = value
	elseif name == "SESSION_STEAL" then
		SESSION_STEAL = value
	elseif name == "ASSUME_DEAD" then
		ASSUME_DEAD = value
	elseif name == "START_SESSION_TIMEOUT" then
		START_SESSION_TIMEOUT = value
	elseif name == "CRITICAL_STATE_ERROR_COUNT" then
		CRITICAL_STATE_ERROR_COUNT = value
	elseif name == "CRITICAL_STATE_ERROR_EXPIRE" then
		CRITICAL_STATE_ERROR_EXPIRE = value
	elseif name == "CRITICAL_STATE_EXPIRE" then
		CRITICAL_STATE_EXPIRE = value
	elseif name == "MAX_MESSAGE_QUEUE" then
		MAX_MESSAGE_QUEUE = value
	else
		error(`[{script.Name}]: Invalid constant name was provided`)
	end

end

function ProfileStore.Test()
	return {
		ActiveSessionCheck = ActiveSessionCheck,
		AutoSaveList = AutoSaveList,
		ActiveProfileLoadJobs = ActiveProfileLoadJobs,
		ActiveProfileSaveJobs = ActiveProfileSaveJobs,
		MockStore = MockStore,
		UserMockStore = UserMockStore,
		UpdateQueue = UpdateQueue,
	}
end

function ProfileStore.New(store_name, template)

	template = template or {}

	if type(store_name) ~= "string" then
		error(`[{script.Name}]: Invalid or missing "store_name"`)
	elseif string.len(store_name) == 0 then
		error(`[{script.Name}]: store_name cannot be an empty string`)
	elseif string.len(store_name) > 50 then
		error(`[{script.Name}]: store_name is too long`)
	end

	if type(template) ~= "table" then
		error(`[{script.Name}]: Invalid template argument`)
	end

	local self
	self = {

		Mock = {

			Name = store_name,

			StartSessionAsync = function(_, profile_key)
				MockFlag = true
				return self:StartSessionAsync(profile_key)
			end,
			MessageAsync = function(_, profile_key, message)
				MockFlag = true
				return self:MessageAsync(profile_key, message)
			end,
			GetAsync = function(_, profile_key, version)
				MockFlag = true
				return self:GetAsync(profile_key, version)
			end,
			VersionQuery = function(_, profile_key, sort_direction, min_date, max_date)
				MockFlag = true
				return self:VersionQuery(profile_key, sort_direction, min_date, max_date)
			end,
			RemoveAsync = function(_, profile_key)
				MockFlag = true
				return self:RemoveAsync(profile_key)
			end
		},

		Name = store_name,

		template = template,
		data_store = nil,
		load_jobs = {},
		mock_load_jobs = {},
		is_ready = true,

	}
	setmetatable(self, ProfileStore)

	local options = Instance.new("DataStoreOptions")
	options:SetExperimentalFeatures({v2 = true})

	if DataStoreState == "NotReady" then

		-- The module is not sure whether DataStores are accessible yet:

		self.is_ready = false

		task.spawn(function()

			repeat task.wait() until DataStoreState ~= "NotReady"

			if DataStoreState == "Access" then
				self.data_store = DataStoreService:GetDataStore(store_name, nil, options)
			end

			self.is_ready = true

		end)

	elseif DataStoreState == "Access" then

		self.data_store = DataStoreService:GetDataStore(store_name, nil, options)

	end

	return self

end

local function RobloxMessageSubscription(profile, unique_session_id)

	local last_roblox_message = 0
	
	local roblox_message_subscription = MessagingService:SubscribeAsync("PS_" .. unique_session_id, function(message)
		if type(message.Data) == "table" and message.Data.LoadCount == profile.SessionLoadCount then
			-- High reaction rate, based on numPlayers × 10 DataStore budget as of writing
			if os.clock() - last_roblox_message > 6 then 
				last_roblox_message = os.clock()
				if profile:IsActive() == true then
					if message.Data.EndSession == true then
						SaveProfileAsync(profile, true, false, "External")
					else
						profile:Save()
					end
				end
			end
		end
	end)

	if profile:IsActive() == true then
		profile.roblox_message_subscription = roblox_message_subscription
	else
		roblox_message_subscription:Disconnect()
	end

end

function ProfileStore:StartSessionAsync(profile_key, params)

	local is_mock = ReadMockFlag()

	if type(profile_key) ~= "string" then
		error(`[{script.Name}]: profile_key must be a string`)
	elseif string.len(profile_key) == 0 then
		error(`[{script.Name}]: Invalid profile_key`)
	elseif string.len(profile_key) > 50 then
		error(`[{script.Name}]: profile_key is too long`)
	end
	
	if params ~= nil and type(params) ~= "table" then
		error(`[{script.Name}]: Invalid params`)
	end
	
	params = params or {}

	if ProfileStore.IsClosing == true then
		return nil
	end
	
	WaitForStoreReady(self)

	local session_token = SessionToken(self.Name, profile_key, is_mock)

	if ActiveSessionCheck[session_token] ~= nil then
		error(`[{script.Name}]: Profile (STORE:{self.Name}; KEY:{profile_key}) is already loaded in this session`)
	end

	ActiveProfileLoadJobs = ActiveProfileLoadJobs + 1
	
	local is_user_cancel = false
	
	local function cancel_condition()
		if is_user_cancel == false then
			if params.Cancel ~= nil then
				is_user_cancel = params.Cancel() == true
			end
			return is_user_cancel
		end
		return true
	end
	
	local user_steal = params.Steal == true

	local force_load_steps = 0 -- Session conflict handling values
	local request_force_load = true
	local steal_session = false

	local start = os.clock()
	local exp_backoff = 1

	while ProfileStore.IsClosing == false and cancel_condition() == false do

		-- Load profile:

		-- SPECIAL CASE - If StartSessionAsync is called for the same key again before another StartSessionAsync finishes,
		-- grab the DataStore return for the new call. The early call will return nil. This is supposed to retain
		-- expected and efficient behavior in cases where a player would quickly rejoin the same server.

		LoadIndex += 1
		local load_id = LoadIndex
		local profile_load_jobs = is_mock == true and self.mock_load_jobs or self.load_jobs
		local profile_load_job = profile_load_jobs[profile_key] -- {load_id, {loaded_data, key_info} or nil}

		local loaded_data, key_info
		local unique_session_id = HttpService:GenerateGUID(false)

		if profile_load_job ~= nil then

			profile_load_job[1] = load_id -- Steal load job
			while profile_load_job[2] == nil do -- Wait for job to finish
				task.wait()
			end
			if profile_load_job[1] == load_id then -- Load job hasn't been double-stolen
				loaded_data, key_info = table.unpack(profile_load_job[2])
				profile_load_jobs[profile_key] = nil
			else
				ActiveProfileLoadJobs = ActiveProfileLoadJobs - 1
				return nil
			end

		else

			profile_load_job = {load_id, nil}
			profile_load_jobs[profile_key] = profile_load_job

			profile_load_job[2] = table.pack(UpdateAsync(
				self,
				profile_key,
				{
					ExistingProfileHandle = function(latest_data)

						if ProfileStore.IsClosing == true or cancel_condition() == true then
							return
						end

						local active_session = latest_data.MetaData.ActiveSession
						local force_load_session = latest_data.MetaData.ForceLoadSession

						if active_session == nil then
							latest_data.MetaData.ActiveSession = {PlaceId, JobId, unique_session_id}
							latest_data.MetaData.ForceLoadSession = nil
						elseif type(active_session) == "table" then
							if IsThisSession(active_session) == false then
								local last_update = latest_data.MetaData.LastUpdate
								if last_update ~= nil then
									if os.time() - last_update > ASSUME_DEAD then
										latest_data.MetaData.ActiveSession = {PlaceId, JobId, unique_session_id}
										latest_data.MetaData.ForceLoadSession = nil
										return
									end
								end
								if steal_session == true or user_steal == true then
									local force_load_interrupted = if force_load_session ~= nil then not IsThisSession(force_load_session) else true
									if force_load_interrupted == false or user_steal == true then
										latest_data.MetaData.ActiveSession = {PlaceId, JobId, unique_session_id}
										latest_data.MetaData.ForceLoadSession = nil
									end
								elseif request_force_load == true then
									latest_data.MetaData.ForceLoadSession = {PlaceId, JobId}
								end
							else
								latest_data.MetaData.ForceLoadSession = nil
							end
						end

					end,
					MissingProfileHandle = function(latest_data)
						
						local is_cancel = ProfileStore.IsClosing == true or cancel_condition() == true

						latest_data.Data = DeepCopyTable(self.template)
						latest_data.MetaData = {
							ProfileCreateTime = os.time(),
							SessionLoadCount = 0,
							ActiveSession = if is_cancel == false then {PlaceId, JobId, unique_session_id} else nil,
							ForceLoadSession = nil,
							MetaTags = {}, -- Backwards compatibility with ProfileService
						}

					end,
					EditProfile = function(latest_data)

						if ProfileStore.IsClosing == true or cancel_condition() == true then
							return
						end

						local active_session = latest_data.MetaData.ActiveSession
						if active_session ~= nil and IsThisSession(active_session) == true then
							latest_data.MetaData.SessionLoadCount = latest_data.MetaData.SessionLoadCount + 1
							latest_data.MetaData.LastUpdate = os.time()
						end

					end,
				},
				is_mock
				))
			if profile_load_job[1] == load_id then -- Load job hasn't been stolen
				loaded_data, key_info = table.unpack(profile_load_job[2])
				profile_load_jobs[profile_key] = nil
			else
				ActiveProfileLoadJobs = ActiveProfileLoadJobs - 1
				return nil -- Load job stolen
			end
		end

		-- Handle load_data:

		if loaded_data ~= nil and key_info ~= nil then
			local active_session = loaded_data.MetaData.ActiveSession
			if type(active_session) == "table" then

				if IsThisSession(active_session) == true then

					-- Profile is now taken by this session:

					local profile = Profile.New(loaded_data, key_info, self, profile_key, is_mock, session_token)
					AddProfileToAutoSave(profile)
					
					if is_mock ~= true and DataStoreState == "Access" then
						
						-- Use MessagingService to quickly detect session conflicts and resolve them quickly:
						task.spawn(RobloxMessageSubscription, profile, unique_session_id) -- Blocking prevention
						
					end

					if ProfileStore.IsClosing == true or cancel_condition() == true then
						-- The server has initiated a shutdown by the time this profile was loaded
						SaveProfileAsync(profile, true) -- Release profile and yield until the DataStore call is finished
						profile = nil -- Don't return the profile object
					end

					ActiveProfileLoadJobs = ActiveProfileLoadJobs - 1
					return profile

				else
					
					if ProfileStore.IsClosing == true or cancel_condition() == true then
						ActiveProfileLoadJobs = ActiveProfileLoadJobs - 1
						return nil
					end

					-- Profile is taken by some other session:

					local force_load_session = loaded_data.MetaData.ForceLoadSession
					local force_load_interrupted = if force_load_session ~= nil then not IsThisSession(force_load_session) else true

					if force_load_interrupted == false then

						if request_force_load == false then
							force_load_steps = force_load_steps + 1
							if force_load_steps >= math.ceil(SESSION_STEAL / LOAD_REPEAT_PERIOD) then
								steal_session = true
							end
						end
						
						-- Request the remote server to end its session:
						if type(active_session[3]) == "string" then
							local session_load_count = loaded_data.MetaData.SessionLoadCount or 0
							task.spawn(MessagingService.PublishAsync, MessagingService, "PS_" .. active_session[3], {LoadCount = session_load_count, EndSession = true})
						end
						
						-- Attempt to load the profile again after a delay
						local wait_until = os.clock() + if request_force_load == true then FIRST_LOAD_REPEAT else LOAD_REPEAT_PERIOD
						repeat task.wait() until os.clock() >= wait_until or ProfileStore.IsClosing == true

					else
						-- Another session tried to load this profile:
						ActiveProfileLoadJobs = ActiveProfileLoadJobs - 1
						return nil
					end

					request_force_load = false -- Only request a force load once

				end

			else
				ActiveProfileLoadJobs = ActiveProfileLoadJobs - 1
				return nil -- In this scenario it is likely that this server started shutting down
			end
		else
			
			-- A DataStore call has likely ended in an error:

			local default_timeout = false

			if params.Cancel == nil then
				default_timeout = os.clock() - start >= START_SESSION_TIMEOUT
			end
			
			if default_timeout == true or ProfileStore.IsClosing == true or cancel_condition() == true then
				ActiveProfileLoadJobs = ActiveProfileLoadJobs - 1
				return nil
			end
			
			task.wait(exp_backoff)  -- Repeat the call shortly
			exp_backoff = math.min(20, exp_backoff * 2)
			
		end

	end

	ActiveProfileLoadJobs = ActiveProfileLoadJobs - 1
	return nil -- Game started shutting down or the request was cancelled - don't return the profile

end

function ProfileStore:MessageAsync(profile_key, message)

	local is_mock = ReadMockFlag()

	if type(profile_key) ~= "string" then
		error(`[{script.Name}]: profile_key must be a string`)
	elseif string.len(profile_key) == 0 then
		error(`[{script.Name}]: Invalid profile_key`)
	elseif string.len(profile_key) > 50 then
		error(`[{script.Name}]: profile_key is too long`)
	end

	if type(message) ~= "table" then
		error(`[{script.Name}]: message must be a table`)
	end

	if ProfileStore.IsClosing == true then
		return false
	end

	WaitForStoreReady(self)

	local exp_backoff = 1

	while ProfileStore.IsClosing == false do

		-- Updating profile:

		local loaded_data = UpdateAsync(
			self,
			profile_key,
			{
				ExistingProfileHandle = nil,
				MissingProfileHandle = nil,
				EditProfile = function(latest_data)

					local global_updates = latest_data.GlobalUpdates
					local update_list = global_updates[2]
					--{
					--	update_index,
					--	{
					--		{update_index, data}, ...
					--	},
					--},

					global_updates[1] += 1
					table.insert(update_list, {global_updates[1], message})

					-- Clearing queue if above limit:

					while #update_list > MAX_MESSAGE_QUEUE do
						table.remove(update_list, 1)
					end

				end,
			},
			is_mock
		)

		if loaded_data ~= nil then
			
			local session_token = SessionToken(self.Name, profile_key, is_mock)
			
			local profile = ActiveSessionCheck[session_token]
			
			if profile ~= nil then
				
				-- The message was sent to a profile that is active in this server:
				profile:Save()
				
			else
				
				local meta_data = loaded_data.MetaData or {}
				local active_session = meta_data.ActiveSession
				local session_load_count = meta_data.SessionLoadCount or 0
				
				if type(active_session) == "table" and type(active_session[3]) == "string" then
					-- Request the remote server to auto-save sooner and receive the message:
					task.spawn(MessagingService.PublishAsync, MessagingService, "PS_" .. active_session[3], {LoadCount = session_load_count})
				end
				
			end

			return true

		else

			task.wait(exp_backoff) -- A DataStore call has likely ended in an error - repeat the call shortly
			exp_backoff = math.min(20, exp_backoff * 2)

		end

	end

	return false

end

function ProfileStore:GetAsync(profile_key, version)

	local is_mock = ReadMockFlag()

	if type(profile_key) ~= "string" then
		error(`[{script.Name}]: profile_key must be a string`)
	elseif string.len(profile_key) == 0 then
		error(`[{script.Name}]: Invalid profile_key`)
	elseif string.len(profile_key) > 50 then
		error(`[{script.Name}]: profile_key is too long`)
	end

	if ProfileStore.IsClosing == true then
		return nil
	end

	WaitForStoreReady(self)

	if version ~= nil and (is_mock or DataStoreState ~= "Access") then
		return nil -- No version support in mock mode
	end

	local exp_backoff = 1

	while ProfileStore.IsClosing == false do

		-- Load profile:

		local loaded_data, key_info = UpdateAsync(
			self,
			profile_key,
			{
				ExistingProfileHandle = nil,
				MissingProfileHandle = function(latest_data)

					latest_data.Data = DeepCopyTable(self.template)
					latest_data.MetaData = {
						ProfileCreateTime = os.time(),
						SessionLoadCount = 0,
						ActiveSession = nil,
						ForceLoadSession = nil,
						MetaTags = {}, -- Backwards compatibility with ProfileService
					}

				end,
				EditProfile = nil,
			},
			is_mock,
			true, -- Use :GetAsync()
			version -- DataStore key version
		)

		-- Handle load_data:

		if loaded_data ~= nil then

			if key_info == nil then
				return nil -- Load was successful, but the key was empty - return no profile object
			end

			local profile = Profile.New(loaded_data, key_info, self, profile_key, is_mock)
			profile.view_mode = true

			return profile

		else

			task.wait(exp_backoff) -- A DataStore call has likely ended in an error - repeat the call shortly
			exp_backoff = math.min(20, exp_backoff * 2)

		end

	end

	return nil -- Game started shutting down - don't return the profile

end

function ProfileStore:RemoveAsync(profile_key)

	local is_mock = ReadMockFlag()

	if type(profile_key) ~= "string" or string.len(profile_key) == 0 then
		error(`[{script.Name}]: Invalid profile_key`)
	end

	if ProfileStore.IsClosing == true then
		return false
	end

	WaitForStoreReady(self)

	local wipe_status = false
	
	local next_in_queue = WaitInUpdateQueue(SessionToken(self.Name, profile_key, is_mock))

	if is_mock == true then -- Used when the profile is accessed through ProfileStore.Mock

		local mock_data_store = UserMockStore[self.Name]

		if mock_data_store ~= nil then
			mock_data_store[profile_key] = nil
			if next(mock_data_store) == nil then
				UserMockStore[self.Name] = nil
			end
		end

		wipe_status = true
		task.wait() -- Simulate API call yield

	elseif DataStoreState ~= "Access" then -- Used when API access is disabled

		local mock_data_store = MockStore[self.Name]

		if mock_data_store ~= nil then
			mock_data_store[profile_key] = nil
			if next(mock_data_store) == nil then
				MockStore[self.Name] = nil
			end
		end

		wipe_status = true
		task.wait() -- Simulate API call yield

	else -- Live DataStore

		wipe_status = pcall(function()
			self.data_store:RemoveAsync(profile_key)
		end)

	end
	
	next_in_queue()

	return wipe_status

end

local ProfileVersionQuery = {}
ProfileVersionQuery.__index = ProfileVersionQuery

function ProfileVersionQuery.New(profile_store, profile_key, sort_direction, min_date, max_date, is_mock)

	local self = {
		profile_store = profile_store,
		profile_key = profile_key,
		sort_direction = sort_direction,
		min_date = min_date,
		max_date = max_date,

		query_pages = nil,
		query_index = 0,
		query_failure = false,

		is_query_yielded = false,
		query_queue = {},

		is_mock = is_mock,
	}
	setmetatable(self, ProfileVersionQuery)

	return self

end

function MoveVersionQueryQueue(self) -- Hidden ProfileVersionQuery method
	while #self.query_queue > 0 do

		local queue_entry = table.remove(self.query_queue, 1)

		task.spawn(queue_entry)

		if self.is_query_yielded == true then
			break
		end

	end
end

local VersionQueryNextAsyncStackingFlag = false
local WarnAboutVersionQueryOnce = false

function ProfileVersionQuery:NextAsync()

	local is_stacking = VersionQueryNextAsyncStackingFlag == true
	VersionQueryNextAsyncStackingFlag = false

	WaitForStoreReady(self.profile_store)

	if ProfileStore.IsClosing == true then
		return nil -- Silently fail :NextAsync() requests
	end

	if self.is_mock == true or DataStoreState ~= "Access" then
		if IsStudio == true and WarnAboutVersionQueryOnce == false then
			WarnAboutVersionQueryOnce = true
			warn(`[{script.Name}]: :VersionQuery() is not supported in mock mode!`)
		end
		return nil -- Silently fail :NextAsync() requests
	end

	local profile
	local is_finished = false

	local function query_job()

		if self.query_failure == true then
			is_finished = true
			return
		end

		-- First "next" call loads version pages:

		if self.query_pages == nil then

			self.is_query_yielded = true

			task.spawn(function()
				VersionQueryNextAsyncStackingFlag = true
				profile = self:NextAsync()
				is_finished = true
			end)

			local list_success, error_message = pcall(function()
				self.query_pages = self.profile_store.data_store:ListVersionsAsync(
					self.profile_key,
					self.sort_direction,
					self.min_date,
					self.max_date
				)
				self.query_index = 0
			end)

			if list_success == false or self.query_pages == nil then
				warn(`[{script.Name}]: Version query fail - {tostring(error_message)}`)
				self.query_failure = true
			end

			self.is_query_yielded = false

			MoveVersionQueryQueue(self)

			return

		end

		local current_page = self.query_pages:GetCurrentPage()
		local next_item = current_page[self.query_index + 1]

		-- No more entries:

		if self.query_pages.IsFinished == true and next_item == nil then
			is_finished = true
			return
		end

		-- Load next page when this page is over:

		if next_item == nil then

			self.is_query_yielded = true
			task.spawn(function()
				VersionQueryNextAsyncStackingFlag = true
				profile = self:NextAsync()
				is_finished = true
			end)

			local success, error_message = pcall(function()
				self.query_pages:AdvanceToNextPageAsync()
				self.query_index = 0
			end)

			if success == false or #self.query_pages:GetCurrentPage() == 0 then
				self.query_failure = true
			end

			self.is_query_yielded = false
			MoveVersionQueryQueue(self)

			return

		end

		-- Next page item:

		self.query_index += 1
		profile = self.profile_store:GetAsync(self.profile_key, next_item.Version)
		is_finished = true

	end

	if self.is_query_yielded == false then
		query_job()
	else
		if is_stacking == true then
			table.insert(self.query_queue, 1, query_job)
		else
			table.insert(self.query_queue, query_job)
		end
	end

	while is_finished == false do
		task.wait()
	end

	return profile

end

function ProfileStore:VersionQuery(profile_key, sort_direction, min_date, max_date)

	local is_mock = ReadMockFlag()

	if type(profile_key) ~= "string" or string.len(profile_key) == 0 then
		error(`[{script.Name}]: Invalid profile_key`)
	end

	-- Type check:

	if sort_direction ~= nil and (typeof(sort_direction) ~= "EnumItem"
		or sort_direction.EnumType ~= Enum.SortDirection) then
		error(`[{script.Name}]: Invalid sort_direction ({tostring(sort_direction)})`)
	end

	if min_date ~= nil and typeof(min_date) ~= "DateTime" and typeof(min_date) ~= "number" then
		error(`[{script.Name}]: Invalid min_date ({tostring(min_date)})`)
	end

	if max_date ~= nil and typeof(max_date) ~= "DateTime" and typeof(max_date) ~= "number" then
		error(`[{script.Name}]: Invalid max_date ({tostring(max_date)})`)
	end

	min_date = typeof(min_date) == "DateTime" and min_date.UnixTimestampMillis or min_date
	max_date = typeof(max_date) == "DateTime" and max_date.UnixTimestampMillis or max_date

	return ProfileVersionQuery.New(self, profile_key, sort_direction, min_date, max_date, is_mock)

end

-- DataStore API access check:
-- The isolated mock-only candidate sets SkipStudioDataStoreProbe=true on this ModuleScript.
-- This avoids ProfileStore's optional diagnostic SetAsync against the experience's real DataStore.
if IsStudio == true and script:GetAttribute("SkipStudioDataStoreProbe") ~= true then

	task.spawn(function()

		local new_state = "NoAccess"

		local status, message = pcall(function()
			-- This will error if current instance has no Studio API access:
			DataStoreService:GetDataStore("____PS"):SetAsync("____PS", os.time())
		end)

		local no_internet_access = status == false and string.find(message, "ConnectFail", 1, true) ~= nil

		if no_internet_access == true then
			warn(`[{script.Name}]: No internet access - check your network connection`)
		end

		if status == false and
			(string.find(message, "403", 1, true) ~= nil or -- Cannot write to DataStore from studio if API access is not enabled
				string.find(message, "must publish", 1, true) ~= nil or -- Game must be published to access live keys
				no_internet_access == true) then -- No internet access

			new_state = if no_internet_access == true then "NoInternet" else "NoAccess"
			print(`[{script.Name}]: Roblox API services unavailable - data will not be saved`)
		else
			new_state = "Access"
			print(`[{script.Name}]: Roblox API services available - data will be saved`)
		end

		DataStoreState = new_state
		ProfileStore.DataStoreState = new_state

	end)

elseif IsStudio == true then

	-- Fail closed: ProfileStore.New will not create a live DataStore handle.
	DataStoreState = "NoAccess"
	ProfileStore.DataStoreState = "NoAccess"

else

	DataStoreState = "Access"
	ProfileStore.DataStoreState = "Access"

end

-- Update loop:

RunService.Heartbeat:Connect(function()

	-- Auto saving:

	local auto_save_list_length = #AutoSaveList
	if auto_save_list_length > 0 then
		local auto_save_index_speed = AUTO_SAVE_PERIOD / auto_save_list_length
		local os_clock = os.clock()
		while os_clock - LastAutoSave > auto_save_index_speed do
			LastAutoSave = LastAutoSave + auto_save_index_speed
			local profile = AutoSaveList[AutoSaveIndex]
			if os_clock - profile.load_timestamp < AUTO_SAVE_PERIOD / 2 then
				-- This profile is freshly loaded - auto saving immediately is not necessary:
				profile = nil
				for _ = 1, auto_save_list_length - 1 do
					-- Move auto save index to the right:
					AutoSaveIndex = AutoSaveIndex + 1
					if AutoSaveIndex > auto_save_list_length then
						AutoSaveIndex = 1
					end
					profile = AutoSaveList[AutoSaveIndex]
					if os_clock - profile.load_timestamp >= AUTO_SAVE_PERIOD / 2 then
						break
					else
						profile = nil
					end
				end
			end
			-- Move auto save index to the right:
			AutoSaveIndex = AutoSaveIndex + 1
			if AutoSaveIndex > auto_save_list_length then
				AutoSaveIndex = 1
			end
			-- Perform save call:
			if profile ~= nil then
				task.spawn(SaveProfileAsync, profile) -- Auto save profile in new thread
			end
		end
	end

	-- Critical state handling:

	if ProfileStore.IsCriticalState == false then
		if #IssueQueue >= CRITICAL_STATE_ERROR_COUNT then
			ProfileStore.IsCriticalState = true
			ProfileStore.OnCriticalToggle:Fire(true)
			CriticalStateStart = os.clock()
			warn(`[{script.Name}]: Entered critical state`)
		end
	else
		if #IssueQueue >= CRITICAL_STATE_ERROR_COUNT then
			CriticalStateStart = os.clock()
		elseif os.clock() - CriticalStateStart > CRITICAL_STATE_EXPIRE then
			ProfileStore.IsCriticalState = false
			ProfileStore.OnCriticalToggle:Fire(false)
			warn(`[{script.Name}]: Critical state ended`)
		end
	end

	-- Issue queue:

	while true do
		local issue_time = IssueQueue[1]
		if issue_time == nil then
			break
		elseif os.clock() - issue_time > CRITICAL_STATE_ERROR_EXPIRE then
			table.remove(IssueQueue, 1)
		else
			break
		end
	end

end)

-- Release all loaded profiles when the server is shutting down:

task.spawn(function()

	while DataStoreState == "NotReady" do
		task.wait()
	end

	if DataStoreState ~= "Access" then

		game:BindToClose(function()
			ProfileStore.IsClosing = true
			task.wait() -- Mock shutdown delay
		end)

		return -- Don't wait for profiles to properly save in mock mode so studio could end the simulation faster

	end

	game:BindToClose(function()

		ProfileStore.IsClosing = true

		-- Release all active profiles:
		-- (Clone AutoSaveList to a new table because AutoSaveList changes when profiles are released)

		local on_close_save_job_count = 0
		local active_profiles = {}
		for index, profile in ipairs(AutoSaveList) do
			active_profiles[index] = profile
		end

		-- Release the profiles; Releasing profiles can trigger listeners that release other profiles, so check active state:
		for _, profile in ipairs(active_profiles) do
			if profile:IsActive() == true then
				on_close_save_job_count = on_close_save_job_count + 1
				task.spawn(function() -- Save profile on new thread
					SaveProfileAsync(profile, true, nil, "Shutdown")
					on_close_save_job_count = on_close_save_job_count - 1
				end)
			end
		end

		-- Yield until all active profile jobs are finished:
		while on_close_save_job_count > 0 or ActiveProfileLoadJobs > 0 or ActiveProfileSaveJobs > 0 do
			task.wait()
		end

		return -- We're done!

	end)

end)

return ProfileStore
```


## ServerScriptService.Server.Trove (ModuleScript)

```luau
--!strict
-- Minimal Trove: one per player. Owns connections and instances and cleans them up together.
local Trove = {}
Trove.__index = Trove

export type Trove = typeof(setmetatable({} :: { _items: { any }, _cleaned: boolean }, Trove))

local function dispose(item: any)
	local kind = typeof(item)
	if kind == "RBXScriptConnection" then
		item:Disconnect()
	elseif kind == "Instance" then
		item:Destroy()
	elseif kind == "function" then
		item()
	elseif kind == "table" then
		if type(item.Destroy) == "function" then
			item:Destroy()
		elseif type(item.Disconnect) == "function" then
			item:Disconnect()
		elseif type(item.Clean) == "function" then
			item:Clean()
		end
	end
end

function Trove.new(): Trove
	return setmetatable({ _items = {}, _cleaned = false }, Trove)
end

function Trove.Add(self: Trove, item: any): any
	if self._cleaned then
		dispose(item) -- the owner already left: never leak late connections
		return item
	end
	table.insert(self._items, item)
	return item
end

function Trove.Connect(self: Trove, signal: RBXScriptSignal, fn: (...any) -> ()): RBXScriptConnection
	return self:Add(signal:Connect(fn))
end

function Trove.Clean(self: Trove)
	self._cleaned = true
	local items = self._items
	self._items = {}
	for i = #items, 1, -1 do
		local ok, err = pcall(dispose, items[i])
		if not ok then
			warn("[Trove] cleanup error: " .. tostring(err))
		end
	end
end

return Trove
```


## ServerScriptService.Server.Loader (ModuleScript)

```luau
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
```


## ServerScriptService.Server.Net (ModuleScript)

```luau
--!strict
-- The API boundary (Hub: Data & Remotes section 3). Every remote goes through here:
-- check sender and payload before rate limiting. Invalid payloads add strikes; ordinary rate-limit drops are logged without strikes.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)

export type Validator = (value: any) -> boolean
export type Rate = { count: number, per: number }
export type Spec = {
	args: { Validator },
	rate: Rate?,
	handler: (player: Player, ...any) -> (),
}

type Bucket = { tokens: number, last: number }
type RateWindow = { count: number, since: number, logged: boolean? }
type Entry = {
	name: string,
	spec: Spec,
	rate: Rate,
	remote: RemoteEvent,
	buckets: { [Player]: Bucket },
	rateWindows: { [Player]: RateWindow },
}

local Net = {}
local entries: { [string]: Entry } = {}
local clientEvents: { [string]: RemoteEvent } = {}
local strikes: { [Player]: { n: number, since: number } } = {}
local remotesFolder: Folder? = nil
local clock: () -> number = os.clock
local function defaultKick(player: Player, message: string)
	player:Kick(message)
end
local kick: (player: Player, message: string) -> () = defaultKick

local function isFinite(v: any): boolean
	return type(v) == "number" and v == v and v > -math.huge and v < math.huge
end

local t = {}
t.number = isFinite
t.boolean = function(v: any): boolean
	return type(v) == "boolean"
end
t.string = function(maxLength: number?): Validator
	local limit = maxLength or Config.Net.MaxStringLength
	return function(v: any): boolean
		return type(v) == "string" and #v <= limit
	end
end
t.integer = function(min: number, max: number): Validator
	return function(v: any): boolean
		return isFinite(v) and v % 1 == 0 and v >= min and v <= max
	end
end
t.range = function(min: number, max: number): Validator
	return function(v: any): boolean
		return isFinite(v) and v >= min and v <= max
	end
end
t.vector3 = function(v: any): boolean
	return typeof(v) == "Vector3" and isFinite(v.X) and isFinite(v.Y) and isFinite(v.Z)
end
t.instance = function(className: string): Validator
	return function(v: any): boolean
		return typeof(v) == "Instance" and v:IsA(className)
	end
end
t.optional = function(inner: Validator): Validator
	return function(v: any): boolean
		return v == nil or inner(v)
	end
end
t.oneOf = function(...: any): Validator
	local allowed = { ... }
	return function(v: any): boolean
		return table.find(allowed, v) ~= nil
	end
end
Net.t = t

local function addStrike(player: Player)
	local now = clock()
	local s = strikes[player]
	if s == nil or now - s.since > Config.Net.StrikeWindowSeconds then
		s = { n = 0, since = now }
		strikes[player] = s
	end
	s.n += 1
	if s.n >= Config.Net.StrikesBeforeKick then
		strikes[player] = nil
		kick(player, "Disconnected: too many invalid requests.")
	end
end

local function reject(entry: Entry, player: Player, reason: string): (boolean, string)
	warn(("[Net] rejected %s from %s: %s"):format(entry.name, player.Name, reason))
	addStrike(player)
	return false, reason
end

local function process(entry: Entry, player: Player, ...: any): (boolean, string?)
	if typeof(player) ~= "Instance" or not player:IsA("Player") then
		return false, "sender is not a player"
	end
	-- A queued event can arrive after PlayerRemoving; creating state then would never be cleaned up.
	if player.Parent ~= Players then
		return false, "sender has left"
	end
	local argc = select("#", ...)
	local args = { ... }
	local validators = entry.spec.args

	-- Invalid payloads are rejected before they can consume a valid-call token.
	if argc > #validators then
		return reject(entry, player, "too many arguments")
	end
	for i = 1, #validators do
		if not validators[i](args[i]) then
			return reject(entry, player, ("argument %d invalid"):format(i))
		end
	end

	local now = clock()
	local windowSeconds = Config.Net.StrikeWindowSeconds
	local rateWindow = entry.rateWindows[player]
	if rateWindow == nil or now - rateWindow.since > windowSeconds then
		rateWindow = { count = 0, since = now }
		entry.rateWindows[player] = rateWindow
	end
	rateWindow.count += 1

	-- Compare valid attempts in the strike window with 3x this remote's
	-- configured allowance for the same duration.
	local strikeThreshold = entry.rate.count
		* (windowSeconds / entry.rate.per)
		* Config.Net.RateStrikeMultiplier

	local bucket = entry.buckets[player]
	if bucket == nil then
		bucket = { tokens = entry.rate.count, last = now }
		entry.buckets[player] = bucket
	end
	bucket.tokens = math.min(entry.rate.count, bucket.tokens + (now - bucket.last) * entry.rate.count / entry.rate.per)
	bucket.last = now
	if bucket.tokens < 1 then
		-- One warning per player per remote per window, so spam cannot flood the server log.
		if not rateWindow.logged then
			rateWindow.logged = true
			warn(("[Net] dropped %s from %s: rate limited"):format(entry.name, player.Name))
		end
		if rateWindow.count > strikeThreshold then
			addStrike(player)
		end
		return false, "rate limited"
	end
	bucket.tokens -= 1

	task.spawn(function()
		local ok, err = pcall(entry.spec.handler, player, table.unpack(args, 1, #validators))
		if not ok then
			warn(("[Net] handler %s errored: %s"):format(entry.name, tostring(err)))
		end
	end)
	return true, nil
end

local function cleanup(player: Player)
	-- Some test/emulator shutdown paths can fire this signal without an argument.
	if typeof(player) ~= "Instance" or not player:IsA("Player") then return end
	strikes[player] = nil
	for _, entry in pairs(entries) do
		entry.buckets[player] = nil
		entry.rateWindows[player] = nil
	end
end

local initialized = false
function Net.init()
	if initialized then return end
	initialized = true
	local folder = ReplicatedStorage:FindFirstChild("Remotes")
	if folder == nil then
		folder = Instance.new("Folder")
		folder.Name = "Remotes"
		folder.Parent = ReplicatedStorage
	end
	remotesFolder = folder :: Folder
	Players.PlayerRemoving:Connect(cleanup)
end

function Net.register(name: string, spec: Spec)
	assert(entries[name] == nil and clientEvents[name] == nil, "[Net] remote already registered: " .. name)
	assert(remotesFolder ~= nil, "[Net] register called before init")
	local rate = spec.rate or (Config.RateLimits :: any)[name]
	assert(rate ~= nil, "[Net] no rate limit for remote " .. name)
	local remote = Instance.new("RemoteEvent")
	remote.Name = name
	remote.Parent = remotesFolder
	local entry: Entry = {
		name = name,
		spec = spec,
		rate = rate,
		remote = remote,
		buckets = {},
		rateWindows = {},
	}
	entries[name] = entry
	remote.OnServerEvent:Connect(function(player: Player, ...: any)
		process(entry, player, ...)
	end)
end

function Net.defineClientEvent(name: string)
	assert(clientEvents[name] == nil and entries[name] == nil, "[Net] remote already defined: " .. name)
	assert(remotesFolder ~= nil, "[Net] defineClientEvent called before init")
	local remote = Instance.new("RemoteEvent")
	remote.Name = name
	remote.Parent = remotesFolder
	clientEvents[name] = remote
end

function Net.send(name: string, player: Player, ...: any)
	local remote = clientEvents[name]
	assert(remote ~= nil, "[Net] unknown client event " .. name)
	remote:FireClient(player, ...)
end

function Net.simulate(name: string, player: Player, ...: any): (boolean, string?)
	local entry = entries[name]
	assert(entry ~= nil, "[Net] unknown remote " .. name)
	return process(entry, player, ...)
end

-- Test seams (not for game code): deterministic clock, kick capture and state inspection.
Net._test = {
	setClock = function(fn: () -> number)
		clock = fn
	end,
	resetClock = function()
		clock = os.clock
	end,
	setKick = function(fn: (player: Player, message: string) -> ())
		kick = fn
	end,
	resetKick = function()
		kick = defaultKick
	end,
	cleanup = cleanup,
	resetStrikes = function(player: Player)
		strikes[player] = nil
	end,
	state = function(player: Player): { strikes: number, buckets: number, rateWindows: number }
		local buckets = 0
		local rateWindows = 0
		for _, entry in pairs(entries) do
			if entry.buckets[player] ~= nil then
				buckets += 1
			end
			if entry.rateWindows[player] ~= nil then
				rateWindows += 1
			end
		end
		local s = strikes[player]
		return {
			strikes = s and s.n or 0,
			buckets = buckets,
			rateWindows = rateWindows,
		}
	end,
}

return Net
```


## ServerScriptService.Server.Data (ModuleScript)

```luau
--!strict
-- Player profiles on ProfileStore (session locked, versioned). Hub: Data & Remotes sections 1-2.
-- Not saved by design: a carried stump, a struck area, a training session.
-- Schema v2 follows Master Guide v1.4 section 7.2.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Config = require(ReplicatedStorage.Shared.Config)
local profileStoreModule = script.Parent.Packages.ProfileStore
if RunService:IsStudio() and not Config.Data.UseLiveStoreInStudio then
	-- Set before require: stops ProfileStore writing its diagnostic key to a real DataStore from Studio.
	profileStoreModule:SetAttribute("SkipStudioDataStoreProbe", true)
end
local ProfileStore = require(profileStoreModule)
local ProfileSchema = require(script.Parent.ProfileSchema)
local Trove = require(script.Parent.Trove)

local Data = {}
local profiles: { [Player]: any } = {}
local troves: { [Player]: any } = {}
local releasing: { [Player]: boolean } = {}
local store: any = nil
local usingMock = false
local changed = Instance.new("BindableEvent")

-- Schema rules live in ProfileSchema.
Data.newTemplate = ProfileSchema.newTemplate
Data.migrate = ProfileSchema.migrate

-- A published copy of this candidate must not touch profiles outside the designated test place.
function Data.isPlaceAllowed(isStudio: boolean, placeId: number): boolean
	return isStudio or table.find(Config.Data.AllowedLivePlaceIds, placeId) ~= nil
end

local function createStore(): any
	local live = ProfileStore.New(Config.Data.StoreName, Data.newTemplate())
	if RunService:IsStudio() and not Config.Data.UseLiveStoreInStudio then
		usingMock = true
		return live.Mock
	end
	return live
end

local function loadProfile(player: Player)
	if troves[player] ~= nil then return end
	if not Data.isPlaceAllowed(RunService:IsStudio(), game.PlaceId) then
		warn(("[Data] development build refused to load profiles in place %d"):format(game.PlaceId))
		player:Kick("This server is running a test build. Please try again later.")
		return
	end
	local trove = Trove.new()
	troves[player] = trove
	local ok, profile = pcall(function()
		return store:StartSessionAsync(Config.Data.KeyPrefix .. player.UserId, {
			Cancel = function()
				return player.Parent ~= Players
			end,
		})
	end)
	if not ok then
		warn(("[Data] failed to start session for %s: %s"):format(player.Name, tostring(profile)))
	end
	if not ok or profile == nil then
		if player.Parent == Players then player:Kick("Could not load your data. Please rejoin.") end
		troves[player] = nil
		trove:Clean()
		changed:Fire()
		return
	end
	if player.Parent ~= Players then
		profile:EndSession()
		troves[player] = nil
		trove:Clean()
		return
	end
	profile:AddUserId(player.UserId)
	-- Migrate before Reconcile: otherwise the new template can fill a missing
	-- version with the current version and hide an unknown/legacy schema.
	local migrated, err = pcall(Data.migrate, profile.Data)
	if not migrated then
		warn(("[Data] migration failed for %s: %s"):format(player.Name, tostring(err)))
		profile:EndSession()
		troves[player] = nil
		trove:Clean()
		player:Kick("Your data could not be loaded. Please rejoin later.")
		changed:Fire()
		return
	end
	profile:Reconcile()
	trove:Add(profile.OnSessionEnd:Connect(function()
		profiles[player] = nil
		changed:Fire()
		if player.Parent == Players and not ProfileStore.IsClosing and not releasing[player] then
			player:Kick("Your data session ended. Please rejoin.")
		end
	end))
	profiles[player] = profile
	changed:Fire()
end

local function release(player: any)
	releasing[player] = true
	local profile = profiles[player]
	profiles[player] = nil
	-- During server shutdown ProfileStore performs the final save and release itself (BindToClose).
	-- Ending the session here as well would race it. Ordinary departures still end the session.
	if profile ~= nil and not ProfileStore.IsClosing then
		profile:EndSession()
	end
	local trove = troves[player]
	troves[player] = nil
	if trove ~= nil then trove:Clean() end
	releasing[player] = nil
	changed:Fire()
end

local function releaseAfterPlayerRemoving(player: any)
	-- PlayerRemoving can run before BindToClose. Wait one Heartbeat so ProfileStore can set
	-- IsClosing and take ownership of the final save when this is a shutdown.
	RunService.Heartbeat:Wait()
	release(player)
end

local function releaseProfile(player: Player)
	if typeof(player) ~= "Instance" or not player:IsA("Player") then return end
	releaseAfterPlayerRemoving(player)
end

function Data.init()
	store = createStore()
	Players.PlayerAdded:Connect(function(player)
		task.spawn(loadProfile, player)
	end)
	Players.PlayerRemoving:Connect(releaseProfile)
	for _, player in ipairs(Players:GetPlayers()) do
		task.spawn(loadProfile, player)
	end
end

function Data.get(player: Player): any?
	local profile = profiles[player]
	return profile ~= nil and profile.Data or nil
end

function Data.waitFor(player: Player): any?
	while profiles[player] == nil and player.Parent == Players do
		changed.Event:Wait()
	end
	return Data.get(player)
end

function Data.saveConfirmed(player: Player, check: (saved: any) -> boolean, timeoutSeconds: number?): boolean
	local profile = profiles[player]
	if profile == nil then return false end
	local result: boolean? = nil
	local done = Instance.new("BindableEvent")
	local function finish(value: boolean)
		if result == nil then
			result = value
			done:Fire()
		end
	end
	local afterSave = profile.OnAfterSave:Connect(function(saved: any)
		-- A throwing check must not leave the caller waiting for the timeout: it counts as "not confirmed".
		local ok, confirmed = pcall(check, saved)
		if not ok then
			warn("[Data] saveConfirmed check errored: " .. tostring(confirmed))
			finish(false)
		elseif confirmed then
			finish(true)
		end
	end)
	local sessionEnd = profile.OnSessionEnd:Connect(function()
		finish(false)
	end)
	task.delay(timeoutSeconds or Config.Data.SaveConfirmTimeoutSeconds, function()
		finish(false)
	end)
	local saveOk, saveErr = pcall(function()
		profile:Save()
	end)
	if not saveOk then
		warn("[Data] profile save errored: " .. tostring(saveErr))
		finish(false)
	end
	if result == nil then done.Event:Wait() end
	afterSave:Disconnect()
	sessionEnd:Disconnect()
	done:Destroy()
	return result == true
end

function Data.trove(player: Player): any?
	return troves[player]
end

-- Test seams (not for game code): drive the real lifecycle with fake players and a fake store.
Data._test = {
	setStore = function(newStore: any)
		store = newStore
	end,
	getStore = function(): any
		return store
	end,
	load = loadProfile,
	release = release,
	releaseAfterPlayerRemoving = releaseAfterPlayerRemoving,
	getProfile = function(player: Player): any?
		return profiles[player]
	end,
	storeIsMock = function(): boolean
		return usingMock
	end,
}

return Data
```


## ServerScriptService.Server.Analytics (ModuleScript)

```luau
--!strict
-- One server-side wrapper for every analytics event (Hub: Data & Remotes section 6).
-- Roblox allows 120 + 20 x CCU requests per minute, so log transactions and aggregates, never per-second ticks.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local AnalyticsService = game:GetService("AnalyticsService")
local Config = require(ReplicatedStorage.Shared.Config)
local Data = require(script.Parent.Data)

local Analytics = {}

-- The service every event goes through. Tests swap it for a fake to check arguments and force failures.
local service: any = AnalyticsService

local MAX_RECENT = 50
local allowedCustom: { [string]: boolean } = {}
local clock: () -> number = os.clock
local windowStart = clock()
local used = 0
local dropped = 0

-- Last events sent, newest last. Read by tests and debugging only.
Analytics.recent = {} :: { { kind: string, name: string } }

local function take(): boolean
	local now = clock()
	if now - windowStart >= Config.Analytics.WindowSeconds then
		windowStart = now
		used = 0
	end
	local budget = Config.Analytics.BaseBudget + Config.Analytics.PerPlayerBudget * #Players:GetPlayers()
	if used >= budget then
		dropped += 1
		return false
	end
	used += 1
	return true
end

local function record(kind: string, name: string)
	table.insert(Analytics.recent, { kind = kind, name = name })
	if #Analytics.recent > MAX_RECENT then
		table.remove(Analytics.recent, 1)
	end
end

local function send(kind: string, name: string, fn: () -> ()): boolean
	if not take() then
		return false
	end
	local ok, err = pcall(fn)
	if not ok then
		warn(("[Analytics] %s %s failed: %s"):format(kind, name, tostring(err)))
		return false
	end
	record(kind, name)
	return true
end

function Analytics.init()
	for _, name in ipairs(Config.Analytics.CustomEvents) do
		allowedCustom[name] = true
	end
end

-- Onboarding funnel step; each step is logged once per player (kept in the profile).
function Analytics.funnel(player: Player, step: number, stepName: string): boolean
	local data = Data.get(player)
	if data == nil then
		return false
	end
	local key = tostring(step)
	if data.onboarding.done[key] then
		return false
	end
	local sent = send("funnel", stepName, function()
		service:LogOnboardingFunnelStepEvent(player, step, stepName)
	end)
	if sent then
		data.onboarding.done[key] = true
	end
	return sent
end

-- Custom event. Names come from Config.Analytics.CustomEvents (Roblox allows at most 100 names).
function Analytics.custom(player: Player, name: string, value: number?): boolean
	if not allowedCustom[name] then
		warn("[Analytics] unknown custom event " .. name)
		return false
	end
	-- AnalyticsService defaults omitted custom-event values to 1. Pass that default explicitly.
	local eventValue = if value == nil then 1 else value
	if type(eventValue) ~= "number" or eventValue ~= eventValue or eventValue == math.huge or eventValue == -math.huge then
		warn("[Analytics] invalid custom event value for " .. name)
		return false
	end
	return send("custom", name, function()
		service:LogCustomEvent(player, name, eventValue)
	end)
end

function Analytics.economy(
	player: Player,
	flow: "Source" | "Sink",
	currency: string,
	endingBalance: number,
	amount: number,
	transactionType: string,
	itemSku: string?
): boolean
	return send("economy", currency, function()
		-- AnalyticsService documents the amount first, then the ending balance. This wrapper keeps its own
		-- parameter order (endingBalance, amount), so the two are swapped here.
		service:LogEconomyEvent(
			player,
			Enum.AnalyticsEconomyFlowType[flow],
			currency,
			amount,
			endingBalance,
			Enum.AnalyticsEconomyTransactionType[transactionType].Name,
			itemSku
		)
	end)
end

-- Wrapper status -> Enum.AnalyticsProgressionType member ("Begin" is "Start" in the enum).
local progressionTypes: { [string]: string } = { Begin = "Start", Complete = "Complete", Fail = "Fail" }

function Analytics.progression(
	player: Player,
	path: string,
	status: "Begin" | "Complete" | "Fail",
	level: number?,
	levelName: string?
): boolean
	return send("progression", path, function()
		local typeName = progressionTypes[status]
		if typeName == nil then
			error("invalid progression status " .. tostring(status))
		end
		local lvl = level or 1
		service:LogProgressionEvent(
			player,
			path,
			(Enum.AnalyticsProgressionType :: any)[typeName],
			lvl,
			levelName or (path .. " " .. tostring(lvl))
		)
	end)
end

function Analytics.droppedCount(): number
	return dropped
end

-- Test seams (not for game code).
Analytics._test = {
	setClock = function(fn: () -> number)
		clock = fn
	end,
	setService = function(fake: any)
		service = fake
	end,
	reset = function()
		service = AnalyticsService
		clock = os.clock
		windowStart = clock()
		used = 0
		dropped = 0
		Analytics.recent = {}
	end,
}

return Analytics
```


## ServerScriptService.Server.ReceiptService (ModuleScript)

```luau
--!strict
-- Single server-side Developer Product receipt handler.
-- Durable idempotency is keyed by PurchaseId in a dedicated DataStore. The player profile
-- contains a temporary pending marker with the grant, so a retry can recover if the server
-- stops after the profile save but before the ledger is marked granted.
local DataStoreService = game:GetService("DataStoreService")
local HttpService = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Config = require(ReplicatedStorage.Shared.Config)
local Data = require(script.Parent.Data)
local ProfileSchema = require(script.Parent.ProfileSchema)

local ReceiptService = {}

export type Env = {
	getPlayer: (userId: number) -> any?,
	getData: (player: any) -> any?,
	confirmSave: (player: any, check: (saved: any) -> boolean) -> boolean,
	ledgerStore: any?,
}

type LedgerStatus = "CLAIMED" | "GRANTED" | "BUSY" | "CONFLICT" | "ERROR"

local grants: { [string]: (player: any, data: any) -> () } = {}
local keyByProductId: { [number]: string } = {}
local processingByUserId: { [number]: boolean } = {}
local registered = false
local ledgerStore: any = nil

-- In-memory stand-in for the ledger DataStore, used in Studio so no real DataStore is opened there.
local function newMemoryStore(): any
	local records: { [string]: any } = {}
	local store = {}
	function store:UpdateAsync(key: string, transform: (any) -> any): any
		local current = records[key]
		local updated = transform(if current ~= nil then table.clone(current) else nil)
		if updated ~= nil then
			records[key] = table.clone(updated)
		end
		local result = records[key]
		return if result ~= nil then table.clone(result) else nil
	end
	return store
end

local function openLedgerStore(isStudio: boolean): (any, boolean)
	-- Always in memory in Studio: ProfileStore can fall back to memory-only profiles there, and a permanent
	-- "granted" record must never outlive the reward it describes.
	if isStudio then
		return newMemoryStore(), true
	end
	return DataStoreService:GetDataStore(Config.Receipts.LedgerStoreName), false
end

local ledgerIsMock = false

local realEnv: Env = {
	getPlayer = function(userId: number)
		return Players:GetPlayerByUserId(userId)
	end,
	getData = function(player: any)
		-- Wait for the profile instead of immediately rejecting a receipt that arrives
		-- during the player's Data load on join.
		return Data.waitFor(player)
	end,
	confirmSave = function(player: any, check: (saved: any) -> boolean)
		return Data.saveConfirmed(player, check, Config.Data.SaveConfirmTimeoutSeconds)
	end,
}

local function matchingRecord(record: any, userId: number, productId: number): boolean
	return type(record) == "table"
		and record.userId == userId
		and record.productId == productId
end

-- The UpdateAsync callback is deliberately non-yielding and side-effect-free.
local function claimOnStore(
	store: any,
	purchaseId: string,
	userId: number,
	productId: number,
	productKey: string,
	claimToken: string
): (LedgerStatus, any?)
	local now = os.time()
	local ok, record = pcall(function()
		return store:UpdateAsync(purchaseId, function(current: any)
			if current == nil then
				return {
					version = 1,
					state = "pending",
					userId = userId,
					productId = productId,
					productKey = productKey,
					claimToken = claimToken,
					claimedAt = now,
					leaseExpiresAt = now + Config.Receipts.ClaimLeaseSeconds,
					attempts = 1,
				}
			end
			if not matchingRecord(current, userId, productId) or current.productKey ~= productKey then
				return current
			end
			if current.state == "granted" then
				return current
			end
			if current.state ~= "pending" or type(current.leaseExpiresAt) ~= "number" then
				return current
			end
			if current.claimToken == claimToken or current.leaseExpiresAt <= now then
				return {
					version = 1,
					state = "pending",
					userId = userId,
					productId = productId,
					productKey = productKey,
					claimToken = claimToken,
					claimedAt = now,
					leaseExpiresAt = now + Config.Receipts.ClaimLeaseSeconds,
					attempts = (if type(current.attempts) == "number" then current.attempts else 0) + 1,
				}
			end
			return current
		end)
	end)
	if not ok then
		warn("[Receipt] ledger claim UpdateAsync failed: " .. tostring(record))
		return "ERROR", nil
	end
	if not matchingRecord(record, userId, productId) or record.productKey ~= productKey then
		return "CONFLICT", record
	end
	if record.state == "granted" then
		return "GRANTED", record
	end
	if record.state == "pending" and record.claimToken == claimToken then
		return "CLAIMED", record
	end
	if record.state == "pending" then
		return "BUSY", record
	end
	return "CONFLICT", record
end

local function releaseOnStore(
	store: any,
	purchaseId: string,
	userId: number,
	productId: number,
	productKey: string,
	claimToken: string
): boolean
	local now = os.time()
	local ok, record = pcall(function()
		return store:UpdateAsync(purchaseId, function(current: any)
			if not matchingRecord(current, userId, productId)
				or current.productKey ~= productKey
				or current.state ~= "pending"
				or current.claimToken ~= claimToken then
				return current
			end
			local released = table.clone(current)
			released.claimToken = nil
			released.leaseExpiresAt = 0
			released.updatedAt = now
			return released
		end)
	end)
	if not ok then
		warn("[Receipt] ledger claim release failed: " .. tostring(record))
		return false
	end
	return type(record) == "table"
		and matchingRecord(record, userId, productId)
		and record.productKey == productKey
		and record.state == "pending"
		and record.claimToken == nil
end

local function completeOnStore(
	store: any,
	purchaseId: string,
	userId: number,
	productId: number,
	productKey: string,
	claimToken: string
): boolean
	local now = os.time()
	local ok, record = pcall(function()
		return store:UpdateAsync(purchaseId, function(current: any)
			if not matchingRecord(current, userId, productId) or current.productKey ~= productKey then
				return current
			end
			if current.state == "granted" then
				return current
			end
			if current.state ~= "pending" or current.claimToken ~= claimToken then
				return current
			end
			return {
				version = 1,
				state = "granted",
				userId = userId,
				productId = productId,
				productKey = productKey,
				grantedAt = now,
				attempts = current.attempts,
			}
		end)
	end)
	if not ok then
		warn("[Receipt] ledger completion UpdateAsync failed: " .. tostring(record))
		return false
	end
	return matchingRecord(record, userId, productId)
		and record.productKey == productKey
		and record.state == "granted"
end

-- Grants must be synchronous. A grant that errors, yields or leaves the profile invalid is rolled back.
-- A grant that could pass a limit (for example the coin cap) must clip to it.
-- The profile marker and grant are saved in one profile save.
function ReceiptService.registerGrant(productKey: string, grant: (player: any, data: any) -> ())
	assert((Config.Products :: any)[productKey] ~= nil, "unknown product key " .. productKey)
	assert(grants[productKey] == nil, "grant already registered for " .. productKey)
	grants[productKey] = grant
end

-- Remembers the contents of every table in the profile so they can be put back without replacing any table.
local function snapshotTables(root: any): { [any]: any }
	local saved: { [any]: any } = {}
	local function visit(value: any)
		if saved[value] ~= nil then
			return
		end
		saved[value] = table.clone(value)
		for _, child in pairs(value) do
			if type(child) == "table" then
				visit(child)
			end
		end
	end
	visit(root)
	return saved
end

local function restoreTables(saved: { [any]: any })
	for target, contents in pairs(saved) do
		table.clear(target)
		for key, value in pairs(contents) do
			target[key] = value
		end
	end
end

local function runGrant(grant: (player: any, data: any) -> (), player: any, data: any): (boolean, any)
	local saved = snapshotTables(data)
	local thread = coroutine.create(grant)
	local ok, err = coroutine.resume(thread, player, data)
	if ok and coroutine.status(thread) ~= "dead" then
		pcall(task.cancel, thread)
		ok, err = false, "grant yielded; grants must be synchronous"
	end
	if ok and data.version == Config.Data.ProfileVersion then
		ok, err = pcall(ProfileSchema.validate, data)
	end
	if not ok then
		restoreTables(saved)
	end
	return ok, err
end

local function cleanupPendingMarker(player: any, data: any, purchaseId: string, env: Env)
	local pending = data.pendingPurchases
	if type(pending) ~= "table" or pending[purchaseId] == nil then
		return
	end
	pending[purchaseId] = nil
	local ok, saved = pcall(env.confirmSave, player, function(snapshot: any): boolean
		local snapshotPending = if type(snapshot) == "table" then snapshot.pendingPurchases else nil
		return type(snapshotPending) ~= "table" or snapshotPending[purchaseId] == nil
	end)
	if not ok or saved ~= true then
		-- The durable ledger is already complete, so this is only profile cleanup.
		warn("[Receipt] completed receipt marker cleanup was not confirmed; ledger remains authoritative.")
	end
end

local function isWholeNumber(value: any): boolean
	return type(value) == "number" and value == value and value > -math.huge and value < math.huge and value % 1 == 0
end

local function processLocked(receiptInfo: any, env: Env): Enum.ProductPurchaseDecision
	local userId = receiptInfo.PlayerId
	local productId = receiptInfo.ProductId
	local purchaseId = receiptInfo.PurchaseId
	if not isWholeNumber(userId) or userId <= 0
		or not isWholeNumber(productId) or productId == 0 or productId < -1
		or type(purchaseId) ~= "string" or purchaseId == ""
		or #purchaseId > Config.Receipts.MaxPurchaseIdLength then
		warn("[Receipt] malformed receipt metadata; leaving receipt unresolved.")
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	local player = env.getPlayer(userId)
	if player == nil or player.UserId ~= userId then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	local data = env.getData(player)
	if data == nil then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	-- Never repair a damaged profile here: overwriting it could erase proof of an earlier grant.
	if type(data.purchases) ~= "table" or (data.pendingPurchases ~= nil and type(data.pendingPurchases) ~= "table") then
		warn("[Receipt] profile purchase history is damaged; leaving receipt unresolved.")
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	local productKey = keyByProductId[productId]
	if productKey == nil then
		warn("[Receipt] unknown product id " .. tostring(productId))
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	local store = env.ledgerStore or ledgerStore
	if store == nil then
		warn("[Receipt] durable ledger store is unavailable.")
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	local claimToken = HttpService:GenerateGUID(false)
	local claimStatus = claimOnStore(store, purchaseId, userId, productId, productKey, claimToken)
	if claimStatus == "ERROR" then
		-- The UpdateAsync result may be unknown after a transport error. Best-effort release
		-- this invocation's token so a later delivery does not wait for the full lease.
		releaseOnStore(store, purchaseId, userId, productId, productKey, claimToken)
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	if claimStatus == "GRANTED" then
		cleanupPendingMarker(player, data, purchaseId, env)
		return Enum.ProductPurchaseDecision.PurchaseGranted
	end
	if claimStatus ~= "CLAIMED" then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	-- Legacy profile history is accepted as proof that an older handler saved the grant.
	local legacyRecorded = table.find(data.purchases, purchaseId) ~= nil

	if not legacyRecorded then
		if data.pendingPurchases == nil then
			data.pendingPurchases = {}
		end
		local pending = data.pendingPurchases
		local previousProductKey = pending[purchaseId]
		if previousProductKey == nil then
			local grant = grants[productKey]
			if grant == nil then
				warn("[Receipt] no grant registered for " .. productKey)
				releaseOnStore(store, purchaseId, userId, productId, productKey, claimToken)
				return Enum.ProductPurchaseDecision.NotProcessedYet
			end
			local grantOk, grantErr = runGrant(grant, player, data)
			if not grantOk then
				warn(("[Receipt] grant %s failed: %s"):format(productKey, tostring(grantErr)))
				releaseOnStore(store, purchaseId, userId, productId, productKey, claimToken)
				return Enum.ProductPurchaseDecision.NotProcessedYet
			end
			pending[purchaseId] = productKey
		elseif previousProductKey ~= productKey then
			warn("[Receipt] profile pending marker conflicts with the receipt product; leaving unresolved.")
			releaseOnStore(store, purchaseId, userId, productId, productKey, claimToken)
			return Enum.ProductPurchaseDecision.NotProcessedYet
		end
	end

	local saveOk, saved = pcall(env.confirmSave, player, function(snapshot: any): boolean
		if legacyRecorded then
			return type(snapshot) == "table"
				and type(snapshot.purchases) == "table"
				and table.find(snapshot.purchases, purchaseId) ~= nil
		end
		return type(snapshot) == "table"
			and type(snapshot.pendingPurchases) == "table"
			and snapshot.pendingPurchases[purchaseId] == productKey
	end)
	if not saveOk or saved ~= true then
		releaseOnStore(store, purchaseId, userId, productId, productKey, claimToken)
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	if not completeOnStore(store, purchaseId, userId, productId, productKey, claimToken) then
		-- Keep the saved profile marker. A later lease claimant will see it and finish
		-- the ledger transaction without applying the grant a second time.
		releaseOnStore(store, purchaseId, userId, productId, productKey, claimToken)
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	if not legacyRecorded then
		cleanupPendingMarker(player, data, purchaseId, env)
	end
	return Enum.ProductPurchaseDecision.PurchaseGranted
end

function ReceiptService.process(receiptInfo: any, envOverride: Env?): Enum.ProductPurchaseDecision
	local env = envOverride or realEnv
	if type(receiptInfo) ~= "table" then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	local userId = receiptInfo.PlayerId
	if not isWholeNumber(userId) or userId <= 0 then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	-- Serialize receipt mutations for one player's profile in this server. A bounded wait
	-- avoids concurrent profile saves; if it expires, Roblox can redeliver the receipt later.
	local waitStarted = os.clock()
	while processingByUserId[userId] do
		if os.clock() - waitStarted >= Config.Receipts.PlayerLockWaitSeconds then
			return Enum.ProductPurchaseDecision.NotProcessedYet
		end
		task.wait(0.05)
	end
	processingByUserId[userId] = true
	local ok, decision = pcall(processLocked, receiptInfo, env)
	processingByUserId[userId] = nil
	if not ok then
		warn("[Receipt] processing failed safely: " .. tostring(decision))
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	return decision
end

function ReceiptService.handler(receiptInfo: any): Enum.ProductPurchaseDecision
	local ok, decision = pcall(ReceiptService.process, receiptInfo)
	if not ok then
		warn("[Receipt] handler errored: " .. tostring(decision))
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	return decision
end

function ReceiptService.missingGrants(products: any?): { string }
	local missing: { string } = {}
	for key, product in pairs(products or Config.Products) do
		if product.productId > 0 and not product.testOnly and grants[key] == nil then
			table.insert(missing, key)
		end
	end
	table.sort(missing)
	return missing
end

function ReceiptService.start()
	local missing = ReceiptService.missingGrants()
	if #missing > 0 then
		error("[Receipt] live products without a grant: " .. table.concat(missing, ", "), 0)
	end
end

function ReceiptService.init()
	assert(not registered, "receipt handler already registered")
	registered = true
	ledgerStore, ledgerIsMock = openLedgerStore(RunService:IsStudio())
	for key, product in pairs(Config.Products :: any) do
		if product.productId > 0 or (product.testOnly and RunService:IsStudio()) then
			keyByProductId[product.productId] = key
		end
	end
	MarketplaceService.ProcessReceipt = ReceiptService.handler
end

-- Test seams; never used by game code.
ReceiptService._test = {
	mapProductId = function(productId: number, productKey: string)
		keyByProductId[productId] = productKey
	end,
	claimOnStore = claimOnStore,
	releaseOnStore = releaseOnStore,
	completeOnStore = completeOnStore,
	newMemoryStore = newMemoryStore,
	ledgerIsMock = function(): boolean
		return ledgerIsMock
	end,
}

return ReceiptService
```
