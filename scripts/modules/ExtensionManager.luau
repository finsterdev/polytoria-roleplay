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
	(C) Finster Corporation 2026 - Open Source
	
	
]]
local module = {}

local config = require(script.Parent.SystemConfig)
function _process(IncludeType: boolean)
	local container = script.Parent.Extensions
	local approved = {} -- blank table to list extensions
	for i, v in config.Extensions do
		local target = container:FindChild(i)
		if not target then
			warn(`[FRP]: A specified extension could not be found: {i}`)
		elseif not v then
			target:Destroy() -- destroy extension if disabled
		else
			local t = require(target)
			local cat = t.Info.Categories

			if not t.Info or not cat then
				target:Destroy() -- Delete the module if it does not provide required information.
				print(`Module {i} was found but did not provide categories. It has been deleted.`)
			end
			if IncludeType then
				approved[i] = cat
			else
				approved[i] = i
			end
		end
	end
	return approved
end
--[[
	
	GetRoles
	Parameters:
		target: Player to filter accessible roles for (enter "None" to ignore)
		group: Group/Extension to filter for (enter "All" to get all roles from everywhere)
	
	Responses:
		able: JSON table with all available roles
		example:
			{
				["Group1"] = { -- will disappear when filtering a specific group
					"Register1",
					"Register2",
				},
			}
	
]]
function module.GetRoles(target: Player | string, group: string)
	local extensions = _process(true)
	local able = {}

	for ExtName, ExtObj in extensions do
		local obj = require(ExtObj)
		local hasRoles = false
		for i, v in obj.Info.Categories do
			if v == "Roles" then
				hasRoles = true
			end
		end
		if not hasRoles then
			continue
		elseif ExtName ~= group and group ~= "All" then
			continue
		end

		able[ExtName] = {}

		for RegisterName, RegisterObj in obj do
			-- Skip the Info table or any non-table entries
			if RegisterObj == obj.Info or type(RegisterObj) ~= "table" then
				continue
			end

			local permitted = false
			local accessData = RegisterObj.Access or {}
			local accessType = accessData.Type or "Public"

			-- If target is "None", bypass player-specific checks (or handle as needed)
			if target == "None" then
				permitted = true
			else
				-- Check specific access types
				if accessType == "Premium" then
					if Purchases.OwnsItemAsync(target, accessData.Item) then
						permitted = true
					end
				elseif accessType == "Unlock" then
					if Achievements.HasAchievement(target.UserId, accessData.Item) then
						permitted = true
					end
				elseif accessType == "Public" then
					permitted = true
				end

				-- Check explicit user IDs list inside Access.People
				if accessData.People then
					for i, v in accessData.People do
						if v == target.UserId then
							permitted = true
							break
						end
					end
				end
			end

			if permitted then
				table.insert(able[ExtName], RegisterName)
			end
		end

		-- Clean up empty groups if no valid roles matched
		if next(able[ExtName]) == nil then
			able[ExtName] = nil
		end
	end

	return able
end

function _compileUI()
	local extensions = _process(true)
	local container = script.Parent.Extensions

	local ServerUICopy = Hidden.FinsterRP.ClientResources:FindChild("UI")
	local ExtCont = ServerUICopy.Scripts

	for i, v in extensions do
		if table.find(extensions[i], "UI") then
			local originalUI = container:FindChild(i):FindChild("UIOperator") -- Main UI script
			if not originalUI then
				continue
			end
			local cloneUI = originalUI:Clone(ExtCont)
			cloneUI.Enabled = false
		else
			continue
		end
	end
end
_compileUI()

return module
