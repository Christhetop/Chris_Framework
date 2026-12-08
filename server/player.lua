Chris.Players = {}

local Player = {}
Player.__index = Player

local function debug(...)
    if Config.Debug then print('^3[chris:debug]^7', ...) end
end

---------------------------------------------------------------------
-- Helpers
---------------------------------------------------------------------
function Chris.GetIdentifier(src)
    local id = GetPlayerIdentifierByType and GetPlayerIdentifierByType(src, 'license')
    if id then return id end
    for i = 0, GetNumPlayerIdentifiers(src) - 1 do
        local v = GetPlayerIdentifier(src, i)
        if v and v:sub(1, 8) == 'license:' then return v end
    end
end

local function resolveJob(name, grade)
    local job = Config.Jobs[name]
    if not job then return nil end
    local g = job.grades[grade]
    if not g then return nil end
    return { name = name, label = job.label, grade = grade, gradeLabel = g.label, pay = g.pay }
end
Chris.ResolveJob = resolveJob

---------------------------------------------------------------------
-- Player methods
---------------------------------------------------------------------
function Player:getData()
    return {
        source = self.source,
        identifier = self.identifier,
        name = self.name,
        money = { cash = self.money.cash, bank = self.money.bank },
        job = self.job,
        metadata = self.metadata,
    }
end

function Player:sync()
    TriggerClientEvent('chris:client:setData', self.source, self:getData())
end

function Player:notify(msg, kind)
    TriggerClientEvent('chris:client:notify', self.source, msg, kind or 'info')
end

function Player:getMoney(account)
    return self.money[account] or 0
end

function Player:addMoney(account, amount, reason)
    amount = math.floor(tonumber(amount) or 0)
    if not Config.Accounts[account] or amount <= 0 then return false end
    self.money[account] = self.money[account] + amount
    self:sync()
    TriggerEvent('chris:moneyChanged', self.source, account, amount, 'add', reason)
    debug(('%s +%d %s (%s)'):format(self.name, amount, account, reason or 'n/a'))
    return true
end

function Player:removeMoney(account, amount, reason)
    amount = math.floor(tonumber(amount) or 0)
    if not Config.Accounts[account] or amount <= 0 then return false end
    if self.money[account] < amount then return false end
    self.money[account] = self.money[account] - amount
    self:sync()
    TriggerEvent('chris:moneyChanged', self.source, account, amount, 'remove', reason)
    return true
end

function Player:setMoney(account, amount, reason)
    amount = math.floor(tonumber(amount) or -1)
    if not Config.Accounts[account] or amount < 0 then return false end
    self.money[account] = amount
    self:sync()
    TriggerEvent('chris:moneyChanged', self.source, account, amount, 'set', reason)
    return true
end

function Player:setJob(name, grade)
    grade = tonumber(grade) or 0
    local job = resolveJob(name, grade)
    if not job then return false end
    self.job = job
    self:sync()
    TriggerEvent('chris:jobChanged', self.source, job)
    return true
end

function Player:setMeta(key, value)
    self.metadata[key] = value
    self:sync()
end

function Player:getMeta(key)
    return self.metadata[key]
end

function Player:save()
    local ped = GetPlayerPed(self.source)
    if ped and ped ~= 0 then
        local c = GetEntityCoords(ped)
        self.position = { x = c.x, y = c.y, z = c.z, w = GetEntityHeading(ped) }
    end
    Chris.DB.savePlayer(self)
    debug('Saved ' .. self.name)
end

---------------------------------------------------------------------
-- Loading
---------------------------------------------------------------------
function Chris.LoadPlayer(src)
    if Chris.Players[src] then return Chris.Players[src] end

    local identifier = Chris.GetIdentifier(src)
    if not identifier then
        DropPlayer(src, 'Chris: no Rockstar license identifier found.')
        return nil
    end

    local name = GetPlayerName(src) or 'Unknown'
    local row = Chris.DB.getPlayer(identifier) or Chris.DB.createPlayer(identifier, name)

    local job = resolveJob(row.job, row.job_grade)
        or resolveJob(Config.DefaultJob.name, Config.DefaultJob.grade)

    local self = setmetatable({
        source = src,
        identifier = identifier,
        name = name,
        money = { cash = row.cash, bank = row.bank },
        job = job,
        metadata = (row.metadata and json.decode(row.metadata)) or {},
        position = (row.position and json.decode(row.position)) or nil,
    }, Player)

    Chris.Players[src] = self
    return self
end

function Chris.GetPlayer(src)
    return Chris.Players[tonumber(src)]
end
