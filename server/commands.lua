local function isAdmin(src)
    return src == 0 or IsPlayerAceAllowed(src, 'chris.admin')
end

local function reply(src, msg)
    if src == 0 then
        print('[chris] ' .. msg)
    else
        TriggerClientEvent('chat:addMessage', src, { color = { 120, 200, 255 }, args = { 'Chris', msg } })
    end
end

-- /setjob [id] [job] [grade]
RegisterCommand('setjob', function(src, args)
    if not isAdmin(src) then return reply(src, 'No permission.') end
    local target = Chris.GetPlayer(args[1])
    if not target then return reply(src, 'Player not found.') end
    local grade = tonumber(args[3]) or 0
    if not target:setJob(args[2], grade) then
        return reply(src, 'Invalid job or grade.')
    end
    target:notify(('Your job is now ~b~%s~s~ (%s)'):format(target.job.label, target.job.gradeLabel))
    reply(src, ('Set %s to %s / %s'):format(target.name, target.job.label, target.job.gradeLabel))
end, false)

-- /givemoney [id] [cash|bank] [amount]
RegisterCommand('givemoney', function(src, args)
    if not isAdmin(src) then return reply(src, 'No permission.') end
    local target = Chris.GetPlayer(args[1])
    if not target then return reply(src, 'Player not found.') end
    if not target:addMoney(args[2], args[3], 'admin:' .. src) then
        return reply(src, 'Usage: /givemoney [id] [cash|bank] [amount]')
    end
    reply(src, ('Gave $%s (%s) to %s'):format(args[3], args[2], target.name))
end, false)

-- /setmoney [id] [cash|bank] [amount]
RegisterCommand('setmoney', function(src, args)
    if not isAdmin(src) then return reply(src, 'No permission.') end
    local target = Chris.GetPlayer(args[1])
    if not target then return reply(src, 'Player not found.') end
    if not target:setMoney(args[2], args[3], 'admin:' .. src) then
        return reply(src, 'Usage: /setmoney [id] [cash|bank] [amount]')
    end
    reply(src, ('Set %s %s to $%s'):format(target.name, args[2], args[3]))
end, false)

-- /saveall
RegisterCommand('saveall', function(src)
    if not isAdmin(src) then return reply(src, 'No permission.') end
    for _, p in pairs(Chris.Players) do p:save() end
    reply(src, 'All players saved.')
end, false)

-- Player commands
RegisterCommand('money', function(src)
    if src == 0 then return end
    local p = Chris.GetPlayer(src)
    if not p then return end
    reply(src, ('Cash: $%d | Bank: $%d'):format(p.money.cash, p.money.bank))
end, false)

RegisterCommand('job', function(src)
    if src == 0 then return end
    local p = Chris.GetPlayer(src)
    if not p then return end
    reply(src, ('%s - %s ($%d per paycheck)'):format(p.job.label, p.job.gradeLabel, p.job.pay))
end, false)
