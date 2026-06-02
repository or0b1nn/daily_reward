fx_version 'cerulean'

game 'gta5'
lua54 'yes'

version 'v1.0.0'
author "r0b1nn"
description = "A simple daily reward system for FiveM"

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua',
    'framework/main.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'framework/server/sv-functions.lua',
    'server/sv-repository.lua',
    'server/sv-rewards.lua',
    'server/sv-commands.lua',
}

dependencies {
    'ox_lib'
}