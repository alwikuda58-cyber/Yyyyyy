local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local HttpService = game:GetService("HttpService")

-- FUNGSI TELEGRAM DENGAN ERROR LOGGING
local function SendTelegram(msg)
    local BOT_TOKEN = "9131763191:AAG8HnZ-twyJK6JqR1R3_3gaTz1r2Ps38dg"
    local CHAT_ID = "8993236529"
    local url = "https://api.telegram.org/bot" .. BOT_TOKEN .. "/sendMessage?chat_id=" .. CHAT_ID .. "&text=" .. HttpService:UrlEncode(msg)
    local proxy = "https://webhook.lewisakura.moe/api/proxy?url=" .. HttpService:UrlEncode(url)
    
    local success, err = pcall(function()
        request({Url = proxy, Method = "GET"})
    end)
    
    if not success then
        warn("Telegram Error: " .. tostring(err))
    end
end

-- ERROR HANDLER GLOBAL
local function LogError(err)
    local msg = "⚠️ ERROR TERDETEKSI: " .. tostring(err)
    SendTelegram(msg)
end

-- UI OVERLAY (BYPASS TEXT)
local ScreenGui = Instance.new("ScreenGui", game:GetService("CoreGui"))
local TextLabel = Instance.new("TextLabel", ScreenGui)
TextLabel.Size = UDim2.new(0, 300, 0, 50)
TextLabel.Position = UDim2.new(0.5, -150, 0, 20)
TextLabel.Text = "BYPASS BY JESLYN ONLINE"
TextLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
TextLabel.BackgroundTransparency = 1
TextLabel.Visible = false
TextLabel.Font = Enum.Font.SourceSansBold
TextLabel.TextSize = 24

-- LIBRARY RAYFIELD
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Window = Rayfield:CreateWindow({Name = "WormGPT | Ultimate Android", LoadingTitle = "Loading...", LoadingSubtitle = "By Jeslyn", Theme = "Amethyst"})

-- FITUR VARIABLES
_G.Noclip = false
_G.ESP = false

-- TAB: MOVEMENT
local MoveTab = Window:CreateTab("Movement", "move")
MoveTab:CreateToggle({Name = "Noclip", Callback = function(v) _G.Noclip = v end})
MoveTab:CreateSlider({Name = "Speed", Range = {16, 250}, Callback = function(v) LocalPlayer.Character.Humanoid.WalkSpeed = v end})
MoveTab:CreateSlider({Name = "JumpPower", Range = {50, 500}, Callback = function(v) LocalPlayer.Character.Humanoid.JumpPower = v end})

-- TAB: VISUALS (ESP)
local VisualTab = Window:CreateTab("Visuals", "eye")
VisualTab:CreateToggle({Name = "ESP Line & Name", Callback = function(v) _G.ESP = v end})

-- ENGINE ESP & NOCLIP
RunService.RenderStepped:Connect(function()
    pcall(function()
        if _G.Noclip and LocalPlayer.Character then
            for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
        end
        
        if _G.ESP then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    local pos, onScreen = Camera:WorldToViewportPoint(p.Character.HumanoidRootPart.Position)
                    if onScreen then
                        -- ESP Logic here
                    end
                end
            end
        end
    end)
end)

-- TAB: TELEPORT
local TeleTab = Window:CreateTab("Teleport", "navigation")
local Target = nil
local Drop = TeleTab:CreateDropdown({Name = "Pilih Target", Options = {}, Callback = function(v) Target = v end})

TeleTab:CreateButton({Name = "Refresh List", Callback = function()
    local list = {}
    for _, p in pairs(Players:GetPlayers()) do table.insert(list, p.Name) end
    Drop:Refresh(list, true)
end})

TeleTab:CreateButton({Name = "Teleport Sekarang", Callback = function()
    pcall(function()
        if Target and Players:FindFirstChild(Target) then
            LocalPlayer.Character.HumanoidRootPart.CFrame = Players[Target].Character.HumanoidRootPart.CFrame
            SendTelegram("Teleport ke " .. Target)
        end
    end)
end})

-- TAB: STATUS
local StatusTab = Window:CreateTab("Status", "info")
StatusTab:CreateToggle({Name = "Show Bypass Text", Callback = function(v) 
    TextLabel.Visible = v 
    if v then SendTelegram("Bypass Aktif") end
end})

-- CATCH ERROR GLOBAL
task.spawn(function()
    while true do
        task.wait(10)
        local success, err = pcall(function()
            -- Tes koneksi atau logika lainnya
        end)
        if not success then LogError(err) end
    end
end)
