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
