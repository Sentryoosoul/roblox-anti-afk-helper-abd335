-- roblox-anti-afk-helper-abd335 - Roblox Anti AFK
-- Paste the loadstring line from README into your executor, or copy this file to your clipboard.

local Settings = {
    enabled = true,
    antiAfk = true,
    antiKick = true,
    autoRejoin = false,
    interval = 15,
}

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function onPlayerAdded(player)
    if player == LocalPlayer then
        return
    end
    -- TODO: add your Anti AFK logic here (Drawing / Highlight / BillboardGui)
    print("[roblox-anti-afk-helper-abd335] player joined: " .. player.Name)
end

Players.PlayerAdded:Connect(onPlayerAdded)

task.spawn(function()
    while task.wait(0.1) do
        if Settings.enabled then
            -- main loop
        end
    end
end)

print("[roblox-anti-afk-helper-abd335] Anti AFK loaded - " .. os.date("%Y-%m-%d"))
