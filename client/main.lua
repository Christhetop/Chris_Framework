Chris.PlayerData = {}
Chris.IsLoaded = false

-- Ask the server to load us once the session is up
CreateThread(function()
    while not NetworkIsSessionStarted() do Wait(100) end
    pcall(function() exports.spawnmanager:setAutoSpawn(false) end)
    TriggerServerEvent('chris:server:loadPlayer')
end)

RegisterNetEvent('chris:client:playerLoaded', function(data, pos)
    Chris.PlayerData = data
    Chris.IsLoaded = true

    local spawn = pos or Config.DefaultSpawn
    local ok = pcall(function()
        exports.spawnmanager:spawnPlayer({
            x = spawn.x, y = spawn.y, z = spawn.z,
            heading = spawn.w or 0.0,
            model = Config.DefaultModel,
            skipFade = false,
        }, function()
            ShutdownLoadingScreen()
            ShutdownLoadingScreenNui()
            TriggerEvent('chris:playerLoaded', Chris.PlayerData)
        end)
    end)

    if not ok then
        SetEntityCoordsNoOffset(PlayerPedId(), spawn.x, spawn.y, spawn.z, false, false, false)
        ShutdownLoadingScreen()
        ShutdownLoadingScreenNui()
        DoScreenFadeIn(500)
        TriggerEvent('chris:playerLoaded', Chris.PlayerData)
    end
end)

RegisterNetEvent('chris:client:setData', function(data)
    Chris.PlayerData = data
    TriggerEvent('chris:dataUpdated', data)
end)

RegisterNetEvent('chris:client:notify', function(msg, kind)
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(msg)
    EndTextCommandThefeedPostTicker(false, true)
end)

-- Client exports
exports('GetPlayerData', function() return Chris.PlayerData end)
exports('IsLoaded', function() return Chris.IsLoaded end)
