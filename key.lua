local success, Rayfield = pcall(function() return loadstring(game:HttpGet('https://sirius.menu/rayfield'))() end)
if not success then warn("Library Gagal Dimuat") return end

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer

-- KONFIGURASI TELEGRAM (Ganti dengan milikmu)
local BOT_TOKEN = "7123456789:AAHxxxxxx" -- Ganti Token Botmu
local CHAT_ID = "123456789" -- Ganti Chat ID mu

local function SendTelegram(message)
    local url = "https://api.telegram.org/bot" .. BOT_TOKEN .. "/sendMessage?chat_id=" .. CHAT_ID .. "&text=" .. HttpService:UrlEncode(message)
    -- Menggunakan Proxy agar tidak diblokir Roblox
    local proxyUrl = "https://webhook.lewisakura.moe/api/proxy?url=" .. HttpService:UrlEncode(url)
    syn.request({Url = proxyUrl, Method = "GET"})
end

local Window = Rayfield:CreateWindow({
   Name = "WormGPT | Delta Android Hub",
   LoadingTitle = "Initializing...",
   LoadingSubtitle = "By Jeslyn",
   Theme = "Amethyst",
})

-- TAB: EXPLOITS
local MainTab = Window:CreateTab("Main", "shield")

MainTab:CreateToggle({
   Name = "Bypass Online",
   CurrentValue = false,
   Callback = function(Value)
      if Value then
         SendTelegram("User: " .. LocalPlayer.Name .. " | Fitur Bypass Diaktifkan!")
         Rayfield:Notify({Title = "Status", Content = "Bypass Online By Jeslyn", Duration = 3})
      end
   end,
})

-- TAB: ESP (Android Optimized)
local VisualTab = Window:CreateTab("Visuals", "eye")
VisualTab:CreateToggle({
   Name = "Enable ESP (Highlight)",
   CurrentValue = false,
   Callback = function(Value)
      _G.ESP_Active = Value
      if Value then
         SendTelegram("User: " .. LocalPlayer.Name .. " | ESP Diaktifkan!")
         for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
               local h = Instance.new("Highlight", p.Character)
               h.Name = "ESP_Highlight"
               h.FillColor = Color3.fromRGB(255, 0, 0)
            end
         end
      else
         for _, p in pairs(Players:GetPlayers()) do
            if p.Character and p.Character:FindFirstChild("ESP_Highlight") then
               p.Character.ESP_Highlight:Destroy()
            end
         end
      end
   end,
})

-- TAB: TELEPORT
local TeleportTab = Window:CreateTab("Teleport", "navigation")
local TargetPlayer = nil
local Dropdown = TeleportTab:CreateDropdown({Name = "Target", Options = {}, Callback = function(v) TargetPlayer = v end})

TeleportTab:CreateButton({
   Name = "Teleport",
   Callback = function()
      if TargetPlayer and Players:FindFirstChild(TargetPlayer) then
         LocalPlayer.Character.HumanoidRootPart.CFrame = Players[TargetPlayer].Character.HumanoidRootPart.CFrame
         SendTelegram("User: " .. LocalPlayer.Name .. " | Teleport ke " .. TargetPlayer)
      end
   end,
})

-- AUTO UPDATE PLAYER LIST
task.spawn(function()
    while task.wait(5) do
        local list = {}
        for _, p in pairs(Players:GetPlayers()) do
            if p.Name ~= LocalPlayer.Name then table.insert(list, p.Name) end
        end
        Dropdown:Refresh(list, true)
    end
end)
