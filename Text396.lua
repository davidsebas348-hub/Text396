--------------------------------------------------
-- TOGGLE
--------------------------------------------------
getgenv().INF_AMMO = not getgenv().INF_AMMO

if not getgenv().INF_AMMO then
	return
end

--------------------------------------------------

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local player = Players.LocalPlayer

--------------------------------------------------
-- FUNCION
--------------------------------------------------

local function applyAmmo(char)

	task.spawn(function()
		while getgenv().INF_AMMO and char and char.Parent do

			for _,tool in pairs(char:GetChildren()) do
				if tool:IsA("Tool") then

					local stats = tool:FindFirstChild("ToolStats")
					if stats then
						local ammo = stats:FindFirstChild("Ammo")

						if ammo and ammo:IsA("NumberValue") then
							if ammo.Value ~= 9999 then
								ammo.Value = 9999
							end
						end
					end

				end
			end

			task.wait(0.1)
		end
	end)

end

--------------------------------------------------
-- PERSONAJE
--------------------------------------------------

if player.Character then
	applyAmmo(player.Character)
end

player.CharacterAdded:Connect(function(char)
	task.wait(0.5)
	if getgenv().INF_AMMO then
		applyAmmo(char)
	end
end)
