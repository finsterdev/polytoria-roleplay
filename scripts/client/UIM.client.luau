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
	
	This is the UI Manager. This is a
	*CORE* script and does not rely on the
	RolesBase module.
	
	This script actively manages all nametags
	seen by the player and how they operate.
]]

local command = script.Parent.Parent.Command.CL

--[[
	
	System Info menu config
	
]]

local EnableSystemInfo = true
local active = false
local activator = command:FindChild("SystemInfo")
local window = script.Parent.Parent:FindChild("SystemInfo")

local windowConfig = {
	ClosedPos = Vector2.New(0.5, 1.5),
	OpenPos = Vector2.New(0.5, 0.5),
}

function toggleUI()
	if active == false then
		active = true
		print("Tweening!")
		window.Visible = true
		local tween = Tween.NewTween()
		tween:SetDirection(Enums.TweenDirection.InOut)
		tween:SetTrans(Enums.TweenTransition.Linear)
		tween:TweenVector2(window.PositionRelative, windowConfig.OpenPos, 0.5, function(vec2)
			window.PositionRelative = vec2
		end)
		print("Tweened!")
	else
		print("Tweening!")
		local tween2 = Tween.NewTween()
		tween2:SetDirection(Enums.TweenDirection.InOut)
		tween2:SetTrans(Enums.TweenTransition.Linear)
		print(tostring(windowConfig.ClosedPos))
		tween2:TweenVector2(window.PositionRelative, windowConfig.ClosedPos, 0.5, function(vec2)
			window.PositionRelative = vec2
		end)
		active = false
		print("Tweened!")
	end
end

activator.Clicked:Connect(toggleUI)
