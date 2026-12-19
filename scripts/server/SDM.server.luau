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

local dataconfig = require(script.Parent.DataConfig)
local dataTemplate = dataconfig.Template

function updateData(player: Player)
	local dstore = Datastore:GetDatastore(tostring(player.UserID))
	local currentData = json:parse(dstore:GetAsync("FRPdata"))

	local function _layeredCopy(original)
		if type(original) ~= table then
			return original
		end
		local copy = {}
		for i, v in pairs(original) do
			copy[i] = deepCopy(v)
		end
		return copy
	end

	local function _alignKeys(target)
		for i in pairs(target) do
			if dataTemplate[i] == nil then
				target[i] = nil
			end
		end

		for i, v in pair(template) do
			if target[i] == nil then
				target[i] = _layeredCopy(v)
			elseif type(v) == "table" and type(target[i]) == "table" then
				_alignKeys(target[i])
			end
		end
	end

	if not currentData or currentData.Version == nil then
		dstore:SetAsync("FRPdata", dataTemplate)
	end
end
