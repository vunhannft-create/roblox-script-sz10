local Players = Game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

getgenv().HitboxExpander = true
getgenv().HitboxSize = 10
getgenv().HitboxRefreshTime = 3

while getgenv().HitboxExpander do
for Index, Player in ipairs(Players:GetPlayers()) do
    if Player.UserId ~= LocalPlayer.UserId and Player.Character and Player.Character:FindFirstChildOfClass("Humanoid") and Player.Character:FindFirstChildOfClass("Humanoid").RootPart then
        local PlayerHumanoid = Player.Character:FindFirstChildOfClass("Humanoid")
        local PlayerRootPart = PlayerHumanoid.RootPart

        PlayerRootPart.CanCollide = false
        PlayerRootPart.Size = Vector3.new(getgenv().HitboxSize, getgenv().HitboxSize, getgenv().HitboxSize)
    end
end
task.wait(getgenv().HitboxRefreshTime)
end
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

-- Tắt bóng
Lighting.GlobalShadows = false

-- Giảm chất lượng môi trường
pcall(function()
	settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
end)

-- Tắt hiệu ứng trong Lighting
for _, v in ipairs(Lighting:GetChildren()) do
	if v:IsA("BloomEffect")
	or v:IsA("BlurEffect")
	or v:IsA("SunRaysEffect")
	or v:IsA("ColorCorrectionEffect")
	or v:IsA("DepthOfFieldEffect") then
		v.Enabled = false
	end
end

-- Tắt hiệu ứng nặng trong map
for _, v in ipairs(Workspace:GetDescendants()) do
	if v:IsA("ParticleEmitter")
	or v:IsA("Trail")
	or v:IsA("Beam")
	or v:IsA("Smoke")
	or v:IsA("Fire")
	or v:IsA("Sparkles") then
		v.Enabled = false
	end
end
