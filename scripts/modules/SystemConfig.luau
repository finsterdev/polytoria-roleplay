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
	
	This module is used to configure active extensions and misc system configuration,
	this module **is not** to configure extensions themselves, only if they are
	enabled or disabled.
]]

local module = {}

module.Extensions = {

	--[[
		"RolesBase" is the primary module that operates this system.
		If you disable this, it will disable core functions like
		nametags, character editing, and others.
		Does not control this module.
	]]
	["RolesBase"] = true,
	-- Enter exact extension names to register here.
}

module.Settings = {
	tools = {
		enabled = true, -- Disable if you want to disable tools across ALL systems
	},
	core = {
		--[[
			
			resetInterval is how many minutes the system will be active until
			firing a complete system reset to all scripts and clients.
			Ideally you should keep this high, as this will be rarely needed.
			
		]]
		resetInterval = 120,
		--[[
			Players set as Admins are different from Staff in roles. They will
			be able to access any/all roles, and will be given access to the
			admin panel to manage all players and the system
		]]
		Admins = {},
		AllowManualReloads = false, -- Allow admins to manually reload the system. (Not recommended)
	},
}

return module
