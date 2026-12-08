local loading = {}

-- Client asks to be loaded once its session starts (also covers resource restarts)
RegisterNetEvent('chris:server:loadPlayer', function()
    local src = source
    if Chris.Players[src] or loading[src] then return end
    loading[src] = true

    while not Chris.DB.ready do Wait(100) end

    local player = Chris.LoadPlayer(src)
    loading[src] = nil
    if not player then return end

    TriggerClientEvent('chris:client:playerLoaded', src, player:getData(), player.position)
    TriggerEvent('chris:playerLoaded', src, player:getData())
    print(('^2[chris]^7 Loaded %s (%d)'):format(player.name, src))
end)

AddEventHandler('playerDropped', function()
    local src = source
    loading[src] = nil
    local player = Chris.Players[src]
    if not player then return end
    player:save()
    Chris.Players[src] = nil
    TriggerEvent('chris:playerDropped', src)
end)

-- Autosave
CreateThread(function()
    while true do
        Wait(Config.SaveInterval * 60000)
        local count = 0
        for _, player in pairs(Chris.Players) do
            player:save()
            count = count + 1
        end
        if count > 0 then print(('^2[chris]^7 Autosaved %d player(s)'):format(count)) end
    end
end)

-- Paychecks
CreateThread(function()
    while true do
        Wait(Config.PaycheckInterval * 60000)
        for _, player in pairs(Chris.Players) do
            local pay = player.job and player.job.pay or 0
            if pay > 0 then
                player:addMoney('bank', pay, 'paycheck')
                player:notify(('Paycheck received: ~g~$%d~s~ (%s)'):format(pay, player.job.label), 'success')
            end
        end
    end
end)

-- Save everyone when the resource stops
AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    for _, player in pairs(Chris.Players) do player:save() end
end)
