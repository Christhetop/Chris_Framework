Chris.DB = { ready = false }

CreateThread(function()
    MySQL.query.await([[
        CREATE TABLE IF NOT EXISTS `chris_players` (
            `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
            `identifier` VARCHAR(60) NOT NULL,
            `name` VARCHAR(64) NOT NULL,
            `cash` INT NOT NULL DEFAULT 0,
            `bank` INT NOT NULL DEFAULT 0,
            `job` VARCHAR(32) NOT NULL DEFAULT 'unemployed',
            `job_grade` INT NOT NULL DEFAULT 0,
            `metadata` LONGTEXT NULL,
            `position` LONGTEXT NULL,
            `last_seen` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
            PRIMARY KEY (`id`),
            UNIQUE KEY `identifier` (`identifier`)
        )
    ]])
    Chris.DB.ready = true
    print(('^2[chris_core]^7 Database ready (v%s)'):format(Chris.Version))
end)

function Chris.DB.getPlayer(identifier)
    return MySQL.single.await('SELECT * FROM chris_players WHERE identifier = ?', { identifier })
end

function Chris.DB.createPlayer(identifier, name)
    MySQL.insert.await(
        'INSERT INTO chris_players (identifier, name, cash, bank, job, job_grade, metadata) VALUES (?, ?, ?, ?, ?, ?, ?)',
        {
            identifier, name,
            Config.StartingMoney.cash, Config.StartingMoney.bank,
            Config.DefaultJob.name, Config.DefaultJob.grade,
            '{}',
        }
    )
    return Chris.DB.getPlayer(identifier)
end

function Chris.DB.savePlayer(p)
    MySQL.update.await(
        'UPDATE chris_players SET name = ?, cash = ?, bank = ?, job = ?, job_grade = ?, metadata = ?, position = ? WHERE identifier = ?',
        {
            p.name, p.money.cash, p.money.bank, p.job.name, p.job.grade,
            json.encode(p.metadata or {}),
            p.position and json.encode(p.position) or nil,
            p.identifier,
        }
    )
end
