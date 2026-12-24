--!strict
-- Server entry point. Services start in this fixed order.
local server = script.Parent
require(server.Loader).start({
	server.Net,
	server.PlotService,
	server.Data,
	server.Analytics,
	server.ReceiptService,
})
