--[[
	
		  ___                       ___           ___           ___           ___           ___     
     /\  \          ___        /\__\         /\  \         /\  \         /\  \         /\  \    
    /::\  \        /\  \      /::|  |       /::\  \        \:\  \       /::\  \       /::\  \   
   /:/\:\  \       \:\  \    /:|:|  |      /:/\ \  \        \:\  \     /:/\:\  \     /:/\:\  \  
  /::\~\:\  \      /::\__\  /:/|:|  |__   _\:\~\ \  \       /::\  \   /::\~\:\  \   /::\~\:\  \ 
 /:/\:\ \:\__\  __/:/\/__/ /:/ |:| /\__\ /\ \:\ \ \__\     /:/\:\__\ /:/\:\ \:\__\ /:/\:\ \:\__\
 \/__\:\ \/__/ /\/:/  /    \/__|:|/:/  / \:\ \:\ \/__/    /:/  \/__/ \:\~\:\ \/__/ \/_|::\/:/  /
      \:\__\   \::/__/         |:/:/  /   \:\ \:\__\     /:/  /       \:\ \:\__\      |:|::/  / 
       \/__/    \:\__\         |::/  /     \:\/:/  /     \/__/         \:\ \/__/      |:|\/__/  
                 \/__/         /:/  /       \::/  /                     \:\__\        |:|  |    
                               \/__/         \/__/                       \/__/         \|__|    
	
	This system was developed by FinsterHorizon

]]

local defaultValues = {
	Name = "",
	Description = [[Add a description to tell others about your character!]],
	Pronouns = "",
	Status = "Roleplaying",
	DOB = "1.1.1970",
}
local SystemConfig = require(script.Parent.Parent.SystemConfig)

local function _stringLimit(string, maxC)
	if utf8.len(string) <= maxC then
		return string
	end
	local byteLimit = utf8.offset(string, maxC + 1)
	return string.sub(string, 1, byteLimit - 1) .. "..."
end

function readData(player: Player)
	local dstore = Datastore:GetDatastore(`frp-{player.UserID}`)
	local compiled = {}
	local roleInfo = json:parse(dstore:Get("roleInfo"))
	if not roleInfo then
		roleInfo = SystemConfig.Defaults.Role
		dstore:SetAsync("roleInfo", json:serialize(roleInfo))
	end
	compiled["Role"] = roleInfo
	local CName = dstore:GetAsync("CName")
	if not CName then
		CName = player.Name
		dstore:SetAsync("CName", player.Name)
	end
	compiled["Name"] = CName
	local CDesc = dstore:GetAsync("CDesc")
	if not CDesc then
		CDesc = defaultValues.Description
		dstore:SetAsync("CDesc", CDesc)
	end
	compiled["Description"] = CDesc
	local CPornouns = dstore:GetAsync("CPronouns")
	if not CPronouns then
		CPronouns = defaultValues.Pronouns
		dstore:SetAsync("CPronouns", CPronouns)
	end
	compiled["Pronouns"] = CPronouns
	local CStatus = dstore:GetAsync("CStatus")
	if not CStatus then
		CStatus = defaultValues.Status
		dstore:SetAsync("CStatus", CStatus)
	end
	compiled["Status"] = CStatus
	local CDOB = dstore:GetAsync("CDOB")
	if not CDOB then
		CDOB = defaultValues.DOB
		dstore:SetAsync("CDOB", CDOB)
	end
	compiled["DOB"] = CDOB

	return compiled
end

function editData(player: Player, issuer: Player, dataTable)
	-- make sure this player is authorised to edit the data
	if player ~= issuer then
		local permitted = false
		for i, v in SystemConfig.Settings.Admins do
			if v == issuer.UserID then
				permitted = true
			end
		end
		if permitted == false then
			return warn("Not authorised to edit another player's data.")
		end
	end
	-- call the datastore and ensure strings are within limits
	local dstore = Datastore:GetDatastore(`frp-{player.UserID}`)
	local Name = _stringLimit(dataTable["Name"], 35)
	local Description = _stringLimit(dataTable["Description"], 2000)
	local Pronouns = _stringLimit(dataTable["Pronouns"], 10)
	local Status = _stringLimit(dataTable["Status"], 20)
	local dob = _stringLimit(dataTable["DOB"], 10)

	dstore:SetAsync("CName", Name)
	dstore:SetAsync("CDesc", Description)
	dstore:SetAsync("CStatus", Status)
	dstore:SetAsync("CPronouns", Pronouns)
	dstore:SetAsync("CDOB", dob)
end

local editEvent = Hidden:FindChild("FinsterRP").Events.editData
Players.PlayerAdded:Connect(readData)
Players.PlayerRemoved:Connect(readData)
