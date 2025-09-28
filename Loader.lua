local games = {
    [310214733] = "Brookhaven",
    [142823291] = "Funky Friday",
    [155615604] = "Prison Life",
    [2753915549] = "Blox Fruits",
    [6888442834] = "Ultra Toilet RP"
}
local currentGame = games[game.PlaceId] or "Unknown"

local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/richie0866/orion-lib/main/orionlib.lua"))()
local window = library:MakeWindow({Name = "🌌 ItsWol Hub - "..currentGame, HidePremium = false, SaveConfig = false, ConfigFolder = "ItsWol"})

local main = window:MakeTab({Name = "Main", Icon = "rbxassetid://4483345998", PremiumOnly = false})
local bypass = window:MakeTab({Name = "Bypass", Icon = "rbxassetid://4483345998", PremiumOnly = false})
local visuals = window:MakeTab({Name = "Visuals", Icon = "rbxassetid://4483345998", PremiumOnly = false})
local hublar = window:MakeTab({Name = "Hublar", Icon = "rbxassetid://4483345998", PremiumOnly = false})

bypass:AddButton({Name = "Gamepass Bypass", Callback = function()
    for _,v in pairs(game:GetDescendants()) do
        if v:IsA("BoolValue") and v.Name:lower():find("pass") then
            v.Value = true
        end
    end
end})

bypass:AddButton({Name = "Badge Bypass", Callback = function()
    local badgeService = game:GetService("BadgeService")
    for _,badge in pairs(badgeService:GetBadgeInfoAsync()) do
        badgeService:AwardBadge(game.Players.LocalPlayer.UserId, badge.Id)
    end
end})

if currentGame == "Funky Friday" then
    main:AddButton({Name = "AutoPlay %100 Sick", Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/LOLking123456/FunkyFriday/main/AutoPlayGUI.lua"))()
    end})
elseif currentGame == "Brookhaven" then
    main:AddButton({Name = "Araç & Kostüm Spawn", Callback = function()
        -- Brookhaven özel içerik buraya
    end})
elseif currentGame == "Ultra Toilet RP" then
    main:AddButton({Name = "Toilet Boss Morph", Callback = function()
        -- Morph bypass kodu buraya
    end})
end

visuals:AddToggle({Name = "Rainbow GUI", Default = false, Callback = function(state)
    if state then
        spawn(function()
            while wait(0.1) do
                window:SetTheme("Dark")
            end
        end)
    end
end})

visuals:AddSlider({Name = "FOV Ayarı", Min = 70, Max = 120, Default = 70, Callback = function(val)
    game.Workspace.CurrentCamera.FieldOfView = val
end})

hublar:AddButton({Name = "Infinite Yield", Callback = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
end})

hublar:AddButton({Name = "CMD-X", Callback = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/CMD-X/CMD-X/master/Source"))()
end})
