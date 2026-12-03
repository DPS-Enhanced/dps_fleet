fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'dps_fleet'
description 'DPS Fleet: the vehicle browser and the workshop on one panel. For Qbox on FiveM for GTAV Enhanced. Called dps-fleet until v3.1.0.'
author 'DPS Enhanced'
version '3.1.0'
repository 'https://github.com/DPS-Enhanced/dps_fleet'

shared_scripts {
    '@ox_lib/init.lua',
    '@qbx_core/modules/lib.lua',
    'config.lua',
    'shared/fields.lua',
    'shared/groups.lua',
    'shared/search.lua',
    'shared/workshop.lua',
}
client_scripts { '@qbx_core/modules/playerdata.lua', 'client.lua', 'client/workshop.lua', 'client/repair.lua', 'client/target.lua', 'client/gear.lua' }
server_scripts { '@oxmysql/lib/MySQL.lua', 'server.lua' }

ui_page 'html/index.html'
files {
    'html/index.html', 'html/style.css', 'html/dps-look.css', 'html/app.js', 'html/dps-logo.svg',
    -- The fonts of the DPS Look and the icon font. They ship here so nothing is loaded from the
    -- internet. Font Awesome Free is under its own licence: see html/fa/LICENSE.txt.
    'html/fonts/*', 'html/fa/css/all.min.css', 'html/fa/webfonts/fa-solid-900.woff2',
    -- Vehicle photos, one per model: html/vehicles/<model>.webp. They are not in the repository.
    -- Each server brings its own. See "Vehicle photos" in the README.
    'html/vehicles/*.webp',
}

-- ox_lib and ox_target are met by dps_lib and dps_target on a DPS Enhanced server: each answers
-- to the old name. dps_core is optional and hands out keys through the server's keys script.
dependencies { 'ox_lib', 'qbx_core', 'oxmysql', 'ox_target' }
