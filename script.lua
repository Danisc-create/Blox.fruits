repeat task.wait() until game:IsLoaded()

-- ================= SERVICES =================
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- ================= PLAYER ==================
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")

-- ================= STATE ===================
local State = {
    AutoFarm = false,
    AutoBuso = false
}

-- ================= GUI MINI =================
local gui = Instance.new("ScreenGui")
gui.Name = "BF_AntiCrash_Final"
gui.ResetOnSpawn = false
gui.Parent = player.PlayerGui

local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0,180,0,140)
frame.Position = UDim2.new(0.03,0,0.35,0)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
frame.Active = true
frame.Draggable = true

local function makeButton(text, y)
    local b = Instance.new("TextButton")
    b.Parent = frame
    b.Size = UDim2.new(0,160,0,35)
    b.Position = UDim2.new(0,10,0,y)
    b.BackgroundColor3 = Color3.fromRGB(45,45,45)
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = text.." : OFF"
    b.TextScaled = true
    return b
end

local farmBtn = makeButton("Auto Farm", 10)
local busoBtn = makeButton("Auto Buso", 55)

farmBtn.MouseButton1Click:Connect(function()
    State.AutoFarm = not State.AutoFarm
    farmBtn.Text = "Auto Farm : "..(State.AutoFarm and "ON" or "OFF")
end)

busoBtn.MouseButton1Click:Connect(function()
    State.AutoBuso = not State.AutoBuso
    busoBtn.Text = "Auto Buso : "..(State.AutoBuso and "ON" or "OFF")
end)

-- ================= FUNCTIONS =================
local function EquipWeapon()
    for _,tool in pairs(player.Backpack:GetChildren()) do
        if tool:IsA("Tool") then
            character.Humanoid:EquipTool(tool)
            return tool
        end
    end
end

-- ================= AUTO FARM (SAFE) ==========
task.spawn(function()
    while task.wait(0.8) do -- delay besar = anti crash
        if State.AutoFarm then
            pcall(function()
                EquipWeapon()
                for _,mob in pairs(workspace.Enemies:GetChildren()) do
                    if mob:FindFirstChild("Humanoid")
                    and mob:FindFirstChild("HumanoidRootPart")
                    and mob.Humanoid.Health > 0 then

                        hrp.CFrame = mob.HumanoidRootPart.CFrame * CFrame.new(0,0,4)

                        local tool = character:FindFirstChildOfClass("Tool")
                        if tool then
                            tool:Activate()
                        end

                        break -- 1 MOB SAJA (AMAN)
                    end
                end
            end)
        end
    end
end)

-- ================= AUTO BUSO (SAFE) ==========
task.spawn(function()
    while task.wait(3) do -- jarang = aman
        if State.AutoBuso then
            pcall(function()
                ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso")
            end)
        end
    end
end)

-- ================= RESPAWN FIX ===============
player.CharacterAdded:Connect(function(char)
    character = char
    hrp = char:WaitForChild("HumanoidRootPart")
end)
