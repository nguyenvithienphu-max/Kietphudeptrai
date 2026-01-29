--// ===============================
--// PUNBIN HUB v2.1 | ALL SEA
--// Auto Quest | Auto Farm | Auto Attack
--// ===============================

repeat task.wait() until game:IsLoaded()

--// ===== KEY =====
local KEY = "PUNBIN-2026"
if _G.PunbinKey ~= KEY then
	game.Players.LocalPlayer:Kick("❌ Sai Key Punbin Hub")
	return
end

--// ===== SERVICES =====
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local RS = game:GetService("RunService")
local Rep = game:GetService("ReplicatedStorage")

--// ===== FLAGS =====
getgenv().AutoAttack = false
getgenv().AutoFarm = false
getgenv().AutoQuest = false

--// ===== COMBAT =====
local CombatFramework = require(Player.PlayerScripts.CombatFramework)
local CameraShaker = require(Rep.Util.CameraShaker)
CameraShaker:Stop()

function Attack()
	pcall(function()
		CombatFramework.activeController.attacking = false
		CombatFramework.activeController:attack()
	end)
end

--// ===== AUTO ATTACK LOOP =====
task.spawn(function()
	while task.wait() do
		if getgenv().AutoAttack or getgenv().AutoFarm then
			Attack()
		end
	end
end)

--// ===== AUTO QUEST =====
function GetQuest()
	pcall(function()
		Rep.Remotes.CommF_:InvokeServer("StartQuest")
	end)
end

task.spawn(function()
	while task.wait(1) do
		if getgenv().AutoQuest then
			GetQuest()
		end
	end
end)

--// ===== AUTO FARM + GOM QUÁI =====
task.spawn(function()
	while task.wait(0.4) do
		if getgenv().AutoFarm then
			for _,mob in pairs(workspace.Enemies:GetChildren()) do
				if mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
					pcall(function()
						Player.Character.HumanoidRootPart.CFrame =
							mob.HumanoidRootPart.CFrame * CFrame.new(0,0,3)
					end)
				end
			end
		end
	end
end)

--// ===== UI =====
local Library = loadstring(game:HttpGet(
	"https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"
))()

local Window = Library.CreateLib("🔥 Punbin Hub v2.1", "DarkTheme")

local MainTab = Window:NewTab("Main")
local MainSec = MainTab:NewSection("Farm & Combat")

MainSec:NewToggle("Auto Attack", "Đánh liên tục", function(v)
	getgenv().AutoAttack = v
end)

MainSec:NewToggle("Auto Farm", "Farm + đánh", function(v)
	getgenv().AutoFarm = v
end)

MainSec:NewToggle("Auto Quest", "Nhận quest tự động", function(v)
	getgenv().AutoQuest = v
end)

local UITab = Window:NewTab("UI")
local UISec = UITab:NewSection("Giao diện")

UISec:NewKeybind("Ẩn / Hiện UI", "Toggle UI", Enum.KeyCode.RightControl, function()
	Library:ToggleUI()
end)

Library:Notify("Punbin Hub v2.1 Loaded ✅", "Script đang hoạt động", 5)
