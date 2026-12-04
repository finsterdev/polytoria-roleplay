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
	
	This is the base roles module. You are free to customise these
	to your liking.

]]
local module = {}

module.Info = { -- Info does NOT contain roles/subroles.
	Categories = { "Roles" },
	Description = "Base roles for the Finster Roleplay System",
}

module["Command"] = { -- Department/division
	Color = Color.New(21, 89, 255), -- Color of the role (not player name)
	Access = {
		--[[
			By default, access can be "Public", "Staff", "Premium", or "Unlock"
			Any other type will need to be registered by another module of yours
			and managed by it. Premium will require a gamepass, Unlock will
			require an achievement registered to your game.
			
			People is usually for staff, but if add IDs, those
			listed will bypass any need for premium/unlock if set.
			
		]]
		Type = "Public",
		Item = 0, -- Item players need to own to access this register
		People = {},
	},
	Icon = 0, -- Leave as 0 to disable

	Subroles = {
		["Captain"] = {
			Clothing = {}, -- Puts these clothing over the player's existing clothing
			Tools = {}, -- Gives players these tools (refreshed every time role changes)
			Abbrev = "Capt", -- Abbreviation/prefix added to various systems
			-- Abbrev will appear as "Capt. [name]", dot added automatically
		},
		["Executive Officer"] = {
			Clothing = {},
			Tools = {},
			Abbrev = "", -- Leave blank to disable entirely.
		},
	},
}

module["Officers"] = {
	Color = Color.New(255, 0, 0),
	Access = {
		Type = "Public",
		Item = 0,
		People = {},
	},
	Icon = 0,

	Subroles = {
		["Lieutenant Commander"] = {
			Clothing = {},
			Tools = {},
			Abbrev = "LtCmdr",
		},
	},
}

return module
