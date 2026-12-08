-- Server exports for other resources.
-- Usage: exports.chris:AddMoney(source, 'cash', 100, 'reason')

exports('GetPlayerData', function(src)
    local p = Chris.GetPlayer(src)
    return p and p:getData() or nil
end)

exports('IsLoaded', function(src)
    return Chris.GetPlayer(src) ~= nil
end)

exports('GetPlayers', function()
    local list = {}
    for src in pairs(Chris.Players) do list[#list + 1] = src end
    return list
end)

exports('GetMoney', function(src, account)
    local p = Chris.GetPlayer(src)
    return p and p:getMoney(account) or 0
end)

exports('AddMoney', function(src, account, amount, reason)
    local p = Chris.GetPlayer(src)
    return p and p:addMoney(account, amount, reason) or false
end)

exports('RemoveMoney', function(src, account, amount, reason)
    local p = Chris.GetPlayer(src)
    return p and p:removeMoney(account, amount, reason) or false
end)

exports('SetMoney', function(src, account, amount, reason)
    local p = Chris.GetPlayer(src)
    return p and p:setMoney(account, amount, reason) or false
end)

exports('GetJob', function(src)
    local p = Chris.GetPlayer(src)
    return p and p.job or nil
end)

exports('SetJob', function(src, name, grade)
    local p = Chris.GetPlayer(src)
    return p and p:setJob(name, grade) or false
end)

exports('GetMetadata', function(src, key)
    local p = Chris.GetPlayer(src)
    return p and p:getMeta(key) or nil
end)

exports('SetMetadata', function(src, key, value)
    local p = Chris.GetPlayer(src)
    if p then p:setMeta(key, value) end
    return p ~= nil
end)

exports('Notify', function(src, msg, kind)
    local p = Chris.GetPlayer(src)
    if p then p:notify(msg, kind) end
end)
