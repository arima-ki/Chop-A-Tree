# ProfileStore Studio diagnostic-probe guard

**Candidate target:** `ServerScriptService.Server.Packages.ProfileStore`

**Candidate ModuleScript attribute:** `SkipStudioDataStoreProbe = true`

**Reason:** the upstream Studio access probe writes a diagnostic key to a real experience DataStore. That write is independent of the game Data module's later selection of `ProfileStore.Mock`.

## Guarded source block

Replace the section beginning at `-- DataStore API access check:` and ending immediately before `-- Update loop:` with:

```luau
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
```

## Behavior

- In guarded Studio copies, the diagnostic probe does not execute.
- ProfileStore state is forced to `NoAccess`, so `ProfileStore.New` does not create a live `DataStore` handle.
- The game Data module can still select `ProfileStore.Mock` for its Studio profile tests.
- Outside Studio, the existing `Access` behavior remains unchanged because the guard is scoped to `IsStudio == true`.

Do not copy this attribute to a live production place as a general toggle. The attribute only changes Studio behavior; it does not replace a proper test namespace or live-testing approval.
