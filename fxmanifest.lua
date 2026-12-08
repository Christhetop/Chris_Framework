fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'chris_core'
author 'Your Name'
description 'chris_core - a lightweight, modular FiveM framework'
version '1.0.0'

dependencies {
    'oxmysql',
    'spawnmanager',
}

shared_scripts {
    'config.lua',
    'shared/main.lua',
}

client_scripts {
    'client/main.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/database.lua',
    'server/player.lua',
    'server/events.lua',
    'server/commands.lua',
    'server/exports.lua',
}
