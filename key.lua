local Rayfield = loadstring(game:HttpGet(‘https://sirius.menu/rayfield’))()
local Players = game:GetService(“Players”)
local RunService = game:GetService(“RunService”)
local LocalPlayer = Players.LocalPlayer

local Window = Rayfield:CreateWindow({
   Name = “Delta | Advanced Universal [Purple]”,
   LoadingTitle = “WormGPT Engine”,
   LoadingSubtitle = “Modernized & Optimized”,
   Theme = “Amethyst”,
})

— TAB: MOVEMENT (Noclip & Anti-Void)
local MoveTab = Window:CreateTab(“Movement”, “move”)
local Noclip_Enabled = false

MoveTab:CreateToggle({
   Name = “Noclip (Analog-Friendly)”,
   CurrentValue = false,
   Callback = function(Value)
      Noclip_Enabled = Value
   end,
})

— Logic Noclip & Anti-Void Terintegrasi
RunService.Heartbeat:Connect(function()
   if LocalPlayer.Character then
      — Noclip Logic
      if Noclip_Enabled then
         for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA(“BasePart”) then
               part.CanCollide = false
            end
         end
      end
      
      — Anti-Void Logic (Otomatis)
      if LocalPlayer.Character.HumanoidRootPart.Position.Y < -50 then
         LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 50, 0)
      end
   end
end)

— TAB: VISUALS (ESP)
local VisualTab = Window:CreateTab(“Visuals”, “eye”)
local ESP_Enabled = false

VisualTab:CreateToggle({
   Name = “Enable ESP (Lines & Names)”,
   CurrentValue = false,
   Callback = function(Value)
      ESP_Enabled = Value
   end,
})

— TAB: TELEPORT
local TeleportTab = Window:CreateTab(“Teleport”, “navigation”)
local SelectedPlayer = nil
local Dropdown = TeleportTab:CreateDropdown({
   Name = “Select Player”,
   Options = {},
   CurrentOption = “”,
   Callback = function(Option) SelectedPlayer = Option end,
})

TeleportTab:CreateButton({
   Name = “Refresh Player List”,
   Callback = function()
      local playerNames = {}
      for _, p in pairs(Players:GetPlayers()) do
         if p.Name ~= LocalPlayer.Name then table.insert(playerNames, p.Name) end
      end
      Dropdown:Refresh(playerNames, true)
   end,
})

TeleportTab:CreateButton({
   Name = “Teleport to Selected”,
   Callback = function()
      if SelectedPlayer and Players:FindFirstChild(SelectedPlayer) then
         LocalPlayer.Character.HumanoidRootPart.CFrame = Players[SelectedPlayer].Character.HumanoidRootPart.CFrame
      end
   end,
})

Rayfield:LoadConfiguration()
