--!strict
-- Server entry point. Services start in this fixed order.
local server = script.Parent
require(server.Loader).boot({
	server.Net,
	server.PlotService,
	server.Data,
	server.BranchLuckService,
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