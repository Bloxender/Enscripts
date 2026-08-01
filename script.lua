--[[
    ================================================================
    [ SCRIPT INFORMATION ]
    Project: Custom Script
    Author: OYB
    YouTube: https://www.youtube.com/channel/UCAlXXV1Hbvf7WbfXARuVtiQ
    
    [ TERMS AND CONDITIONS ]
    - You ARE allowed to use and modify this script for your own games.
    - You ARE NOT allowed to re-upload, redistribute, or claim 
      ownership of this script.
    - Removing or altering these credits is strictly prohibited.
    
    Copyright (c) 2026 OYB. All rights reserved.
    ================================================================
]]

-- ⚠️ IMPORTANT: Put this code at the VERY TOP of your Main Script (before obfuscating) ⚠️

local ProtectionConfig = {
    -- 🔴 CRITICAL: This MUST exactly match the 'Secret' value in your Key System's Config!
    -- If your Key System has: Secret = "Test"
    -- Then this must also be: SecretKey = "Test"
    SecretKey = "1234",
    
    -- The name of your Hub (shown in the kick message if they try to bypass)
    HubName = "EN Script"
}

-- Anti-Bypass Logic: Checks if the Key System successfully set the global variable
if not _G[ProtectionConfig.SecretKey] then
    local player = game:GetService("Players").LocalPlayer
    if player then
        player:Kick("\n🛡️ Unauthorized Execution 🛡️\n\nPlease use the official Key System to run " .. ProtectionConfig.HubName)
    end
    return -- Stops the rest of the script from loading!
end

-------------------------------------------------------------------------------
-- 👇 YOUR MAIN SCRIPT CODE STARTS HERE 👇
-------------------------------------------------------------------------------

print(ProtectionConfig.HubName .. " Loaded Successfully!")


-- 🟦 ENScripts Loader GUI
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "ENScriptsHub"

local function notify(title, text)
    local frame = Instance.new("Frame", gui)
    frame.Size = UDim2.new(0, 450, 0, 250) -- ✅ bigger box
    frame.Position = UDim2.new(1, -470, 1, -270)
    frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    frame.BorderSizePixel = 0

    local corner = Instance.new("UICorner", frame)
    corner.CornerRadius = UDim.new(0, 12)

    -- Title Label
    local titleLabel = Instance.new("TextLabel", frame)
    titleLabel.Size = UDim2.new(1, -20, 0, 40)
    titleLabel.Position = UDim2.new(0, 10, 0, 10)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title
    titleLabel.TextColor3 = Color3.fromRGB(0, 255, 255)
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextScaled = true
    titleLabel.TextWrapped = true

    -- Content Label
    local label = Instance.new("TextLabel", frame)
    label.Size = UDim2.new(1, -20, 1, -60)
    label.Position = UDim2.new(0, 10, 0, 50)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextWrapped = true
    label.TextYAlignment = Enum.TextYAlignment.Top
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextScaled = false
    label.Font = Enum.Font.Gotham
    label.TextSize = 18

    -- Animate in
    frame:TweenPosition(UDim2.new(1, -470, 1, -320), "Out", "Quad", 0.4, true)

    task.wait(6) -- display time
    frame:TweenPosition(UDim2.new(1, 0, 1, -320), "In", "Quad", 0.4, true)
    task.wait(0.4)
    frame:Destroy()
end

-- 🎮 Your games
local games = {
    [13379208636] = {
        name = "Attack On Titan Revolution (AOTR)",
        run = function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/LunarZR/bomba/refs/heads/main/AOTR1"))()
        end
    },
    [131623223084840] = {
        name = "Escape Tsunami for Brainrot (ETFB)",
        run = function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/gumanba/Scripts/refs/heads/main/EscapeTsunamiForBrainrots", true))()
        end
    },
    [123657429151726] = {
        name = "Guess My Number",
        run = function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/gumanba/Scripts/main/GuessMyNumber"))()
        end
    },
    [106683702021527] = {
        name = "Guess The Slapper",
        run = function()
            loadstring(game:HttpGet("https://pastebin.com/raw/xEp5Mta6"))()
            task.wait(1)
            loadstring(game:HttpGet("https://raw.githubusercontent.com/DeveloperScripter/themagic/refs/heads/main/GuessTheSlapper"))()
        end
    }
}

-- 📜 Build supported list
local supported = {}
for _, data in pairs(games) do
    table.insert(supported, "• " .. data.name)
end

-- Show all supported games first
notify("🔷 ENScripts", "SUPPORTED GAMES:\n\n" .. table.concat(supported, "\n"))

-- 🎯 Check game
local gameData = games[game.PlaceId]

if gameData then
    notify("🔷 ENScripts Loading...", "🎮 " .. gameData.name .. "\n\nPlease wait...")
    gameData.run()
else
    notify("🔷 ENScripts", "❌ Not supported in this game!")
end
