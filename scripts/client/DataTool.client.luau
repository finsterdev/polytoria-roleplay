local outputBox = script.Parent.Output
local Server = ScriptService:FindChild("FinsterDataTool")
local bcast = Server.Broadcaster -- NetworkEvent

local statOutput = script.Parent.Status

local Buttons = {
	["Clear"] = script.Parent.Clear,
	["Save"] = script.Parent.Save,
	["Template"] = script.Parent.LoadTemp,
	["BDelete"] = script.Parent["Delete"],
	["Load"] = script.Parent.Load,
}

local Configs = {
	["TranslateJSON"] = script.Parent.SAJToggle.Text,
}

function _bServer(action, input)
	local netmsg = NetMessage.New()
	netmsg:AddString("action", action)

	-- Read current input box text dynamically when the function runs
	netmsg:AddString("td", script.Parent.TDatastoreInput.Text)
	netmsg:AddString("tr", script.Parent.TRecordInput.Text)

	if input then
		if Configs.TranslateJSON == "On" then
			local tmpJ = json:serialize(input)
			netmsg:AddString("input", tmpJ)
		else
			netmsg:AddString("input", input)
		end
	end

	bcast:InvokeServer(netmsg)
end

local LCT = 0
Buttons.BDelete.Clicked:Connect(function()
	local clickGap = 0.5
	local currentTime = tick()

	if currentTime - LCT < clickGap then
		_bServer("Delete")
	end

	-- Update LCT on every click so double-clicking works properly
	LCT = currentTime
end)

script.Parent.Load.Clicked:Connect(function()
	_bServer("Load")
end)

script.Parent.Save.Clicked:Connect(function()
	_bServer("Save", outputBox.Text)
end)

script.Parent.Clear.Clicked:Connect(function()
	outputBox.Text = ""
end)

script.Parent.SAJToggle.Clicked:Connect(function()
	if Configs.TranslateJSON == "On" then
		script.Parent.SAJToggle.Text = "Off"
		script.Parent.SAJToggle.Color = Color.FromHex("#ff4540")
	else
		script.Parent.SAJToggle.Text = "On"
		script.Parent.SAJToggle.Color = Color.FromHex("#39c100")
	end
	Configs.TranslateJSON = script.Parent.SAJToggle.Text
end)

bcast.InvokedClient:Connect(function(msg: NetMessage)
	local status = msg:GetString("status")
	local response = msg:GetString("response")

	print(status)
	print(response)

	if status == "Success" then
		statOutput.Color = Color.FromHex("#006800")
		if response ~= "Record deleted successfully" and response ~= "Data saved successfully" then
			outputBox.Text = response
		end
	else
		statOutput.Color = Color.FromHex("#a00000")
	end
	statOutput.Text = tostring(response)
end)
