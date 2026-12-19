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
	
	This module handles and regulates data across the
	system. It is recommended you do not modify this
	at all.
	
	-- Data Saving Process
	The player's data is always parsed from a JSON
	string to a luau table upon joining, then is
	serialized upon leaving the world. If your
	extension needs to access the data, you will
	need to remember this before doing anything
	with it.
	
]]
local module = {}

module.Template = {
	Version = "Alpha", -- Change every time template is changed in the live game
	Role = {
		-- When a new player joins, these will be changed to the default role configured in SystemConfig
		Group = "RolesBase",
		Register = "Command",
		Subrole = "Captain",
	},
	Character = {
		Name = "", -- example: John D. Smith
		Description = [[]], -- extra info about the character
		Pronouns = "", -- he/him she/her etc
		Status = "Unknown", -- "Active Duty", "KIA", "Unknown"
		DOB = "", -- character's dob
	},
}

return module
