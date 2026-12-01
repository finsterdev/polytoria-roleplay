local event = script.Parent.Broadcaster
local admins = { 761367 }
local AllowTests = true

function ResponseService(target, response, status)
	local netmsg = NetMessage.New()
	netmsg:AddString("response", tostring(response))
	netmsg:AddString("status", status)

	event:InvokeClient(netmsg, target)
end

function _deleteData(sender, td, tr)
	local connection = Datastore:GetDatastore(td)
	local success, err = pcall(function()
		connection:RemoveAsync(tr)
	end)

	if success then
		ResponseService(sender, "Record deleted successfully", "Success")
	else
		ResponseService(sender, tostring(err), "Error")
	end
	connection:Disconnect()
end

function _saveData(sender, td, tr, input)
	local connection = Datastore:GetDatastore(td)
	local success, err = pcall(function()
		connection:SetAsync(tr, input)
	end)

	if success then
		ResponseService(sender, "Data saved successfully", "Success")
	else
		ResponseService(sender, tostring(err), "Error")
	end
end

function _loadData(sender, td, tr)
	local connection = Datastore:GetDatastore(td)
	-- Capture BOTH success and the actual returned data from GetAsync
	local success, result = pcall(function()
		connection:GetAsync(tr)
	end)

	if success then
		-- Send the retrieved data back to the client
		ResponseService(sender, connection:GetAsync(tr), "Success")
	else
		-- If it failed, send the error message
		ResponseService(sender, tostring(result), "Error")
	end
end

--[[
	
	parameters:
		action: action the user wants to do
		td: target datastore
		tr: target record
		sender: Requesting user
	
	responses:
		none
]]

function _switchboard(action: string, td: string, tr: string, sender: Player, input: string)
	if not action or not td or not tr or not sender then
		return print("Error: Some needed data not provided.")
	end
	local permitted = false
	for i, v in admins do
		if v == sender.UserID then
			permitted = true
		elseif world.IsLocalTest and AllowTests then
			permitted = true
		else
			continue
		end
	end
	if not permitted then
		return warn(`Unauthorised user tried to edit data. ID: {sender.UserID}`)
	end

	if action == "Load" then
		_loadData(sender, td, tr)
	elseif action == "Save" then
		_saveData(sender, td, tr, input)
	elseif action == "Delete" then
		_deleteData(sender, td, tr, input)
	end
end

event.InvokedServer:Connect(function(sender, msg)
	local action = msg:GetString("action")
	local td = msg:GetString("td")
	local tr = msg:GetString("tr")
	local input = ""
	if msg:GetString("input") then
		input = msg:GetString("input")
	end

	_switchboard(action, td, tr, sender, input)
end)
