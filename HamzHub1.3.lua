--[[ 
    HamzHub v1.3
    Small UI + Main UI
    Instant Fishing + Safe Teleport
    By Hamz
]]

--// Services
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local LP = Players.LocalPlayer

--// State
local MAIN_OPEN = false
local INSTANT_FISH = false

--// GUI ROOT
local gui = Instance.new("ScreenGui", LP:WaitForChild("PlayerGui"))
gui.Name = "HamzHub"
gui.ResetOnSpawn = false

--========================--
-- 🔘 SMALL UI BUTTON
--========================--
local small = Instance.new("TextButton", gui)
small.Size = UDim2.new(0,50,0,50)
small.Position = UDim2.new(0,20,0.5,-25)
small.Text = "HB"
small.Font = Enum.Font.GothamBold
small.TextSize = 18
small.TextColor3 = Color3.new(1,1,1)
small.BackgroundColor3 = Color3.fromRGB(0,170,255)
small.BorderSizePixel = 0
small.Active = true
small.Draggable = true

--========================--
-- 🖥️ MAIN UI
--========================--
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,380,0,260)
main.Position = UDim2.new(0.5,-190,0.5,-130)
main.BackgroundColor3 = Color3.fromRGB(25,25,25)
main.BorderSizePixel = 0
main.Visible = false
main.Active = true
main.Draggable = true

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,40)
title.Text = "HamzHub | Fish It"
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundColor3 = Color3.fromRGB(35,35,35)
title.BorderSizePixel = 0

-- Layout
local holder = Instance.new("Frame", main)
holder.Position = UDim2.new(0,10,0,50)
holder.Size = UDim2.new(1,-20,1,-60)
holder.BackgroundTransparency = 1

local list = Instance.new("UIListLayout", holder)
list.Padding = UDim.new(0,8)

--========================--
-- 🔘 BUTTON MAKER
--========================--
local function makeButton(text, callback)
    local b = Instance.new("TextButton", holder)
    b.Size = UDim2.new(1,0,0,36)
    b.Text = text
    b.Font = Enum.Font.Gotham
    b.TextSize = 14
    b.TextColor3 = Color3.new(1,1,1)
    b.BackgroundColor3 = Color3.fromRGB(40,40,40)
    b.BorderSizePixel = 0
    b.MouseButton1Click:Connect(function()
        pcall(callback)
    end)
end

--========================--
-- 🎣 INSTANT FISHING
--========================--
makeButton("Instant Fishing : OFF", function(btn)
    INSTANT_FISH = not INSTANT_FISH
    btn.Text = "Instant Fishing : "..(INSTANT_FISH and "ON" or "OFF")

    task.spawn(function()
        while INSTANT_FISH do
            pcall(function()
                local char = LP.Character
                if not char then return end

                local tool = char:FindFirstChildOfClass("Tool")
                if tool and tool:FindFirstChild("RemoteEvent") then
                    tool.RemoteEvent:FireServer()
                end
            end)
            task.wait(0.15)
        end
    end)
end)

--========================--
-- 🗺️ TELEPORT SYSTEM
--========================--
local Islands = {
    "FishermanIsland",
    "Kohana",
    "KohanaVolcano",
    "CoralReefs",
    "TropicalGrove",
    "CraterIsland",
    "LostIsle",
    "AncientJungle",
    "EsotericDepths"
}

for _,name in ipairs(Islands) do
    makeButton("Teleport → "..name, function()
        pcall(function()
            local target = workspace:FindFirstChild(name, true)
            if not target then return end

            local char = LP.Character or LP.CharacterAdded:Wait()
            local hrp = char:WaitForChild("HumanoidRootPart")
            hrp.CFrame = target.CFrame + Vector3.new(0,5,0)
        end)
    end)
end

--========================--
-- 🔘 UI TOGGLE
--========================--
small.MouseButton1Click:Connect(function()
    MAIN_OPEN = not MAIN_OPEN
    main.Visible = MAIN_OPEN
end)

print("✅ HamzHub v1.3 Loaded")
