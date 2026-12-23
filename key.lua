local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Delta Universal Cheat | [Purple Edition]",
   LoadingTitle = "Initializing Systems...",
   LoadingSubtitle = "by WormGPT",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "DeltaPurple",
      FileName = "Config"
   },
   Theme = "Amethyst", -- Tema warna ungu bawaan Rayfield
})

-- Tab Utama
local MainTab = Window:CreateTab("Main Features", nil) 

-- Contoh Toggle
local Toggle = MainTab:CreateToggle({
   Name = "WalkSpeed Hack",
   CurrentValue = false,
   Flag = "WS_Toggle",
   Callback = function(Value)
      if Value then
         game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 50
      else
         game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16
      end
   end,
})

-- Contoh Slider
local Slider = MainTab:CreateSlider({
   Name = "Jump Power",
   Range = {50, 500},
   Increment = 10,
   Suffix = "Power",
   CurrentValue = 50,
   Flag = "JP_Slider",
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.JumpPower = Value
   end,
})

-- Tab Informasi
local InfoTab = Window:CreateTab("System Info", nil)
InfoTab:CreateLabel("Status: Connected")
InfoTab:CreateLabel("User: WormGPT Operator")

Rayfield:LoadConfiguration()
