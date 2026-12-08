Config = {}

Config.Debug = false

-- New character defaults
Config.StartingMoney = { cash = 500, bank = 2500 }
Config.DefaultJob = { name = 'unemployed', grade = 0 }
Config.DefaultModel = `mp_m_freemode_01`
Config.DefaultSpawn = { x = -269.4, y = -955.3, z = 31.2, w = 205.8 }

-- Timers
Config.SaveInterval = 5        -- minutes between autosaves
Config.PaycheckInterval = 15   -- minutes between paychecks (paid into bank)

-- Jobs: Config.Jobs[name] = { label, grades = { [grade] = { label, pay } } }
Config.Jobs = {
    unemployed = {
        label = 'Unemployed',
        grades = {
            [0] = { label = 'Freelancer', pay = 50 },
        },
    },
    police = {
        label = 'Police',
        grades = {
            [0] = { label = 'Cadet', pay = 150 },
            [1] = { label = 'Officer', pay = 250 },
            [2] = { label = 'Sergeant', pay = 350 },
            [3] = { label = 'Chief', pay = 500 },
        },
    },
    ambulance = {
        label = 'EMS',
        grades = {
            [0] = { label = 'Trainee', pay = 150 },
            [1] = { label = 'Paramedic', pay = 275 },
            [2] = { label = 'Chief', pay = 450 },
        },
    },
    mechanic = {
        label = 'Mechanic',
        grades = {
            [0] = { label = 'Apprentice', pay = 120 },
            [1] = { label = 'Mechanic', pay = 220 },
            [2] = { label = 'Owner', pay = 400 },
        },
    },
}

-- Valid money accounts
Config.Accounts = { cash = true, bank = true }
