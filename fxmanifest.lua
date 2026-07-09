

fx_version 'cerulean'
lua54 'yes'
game "gta5"
replace_level_meta 'gta5'

author 'Forge Development'
description 'fd-cayoperico | MLO map bundle (Cayo Perico + interiors) — description by Sangam King'
version '1.0'

this_is_a_map 'yes'

ui_page 'src/web/dist/index.html'

files {
    'tstudio_timecycles.xml',
    'src/web/dist/**/*',
    'elevators/*.lua',
    'patches/*.lua',
    'entitysets/*.lua',
    'gta5.meta',
    'doortuning.ymt',
    'heightmap.dat',
    'audio/tstudio_door_game.dat151.rel'
}

data_file 'TIMECYCLEMOD_FILE' 'tstudio_timecycles.xml'
data_file 'AUDIO_GAMEDATA' 'audio/tstudio_door_game.dat'

shared_scripts {
    'config.lua',
    'utils/utils.lua',
    'utils/misc.lua',
    'utils/zone_utils.lua',
}

client_scripts {
    'src/keys.lua',
    'src/ragemenu.lua',
    'client/Elevator.lua',
    'client/CarElevator.lua',
    'client/elevator_loader.lua',
    'client/activate_ipl.lua',
    'client/entitysets_loader.lua',
    'client/ipl_blocker.lua',
    'client/privacy_glass.lua',
    'client/dry_volume.lua',
}

server_scripts {
    'server/patch_loader.lua',
    'server/resource_monitor.lua',
}

dependencies {
    '/server:4960',     -- ⚠️PLEASE READ⚠️; Requires at least SERVER build 4960.
    '/gameBuild:2545',  -- ⚠️PLEASE READ⚠️; Requires at least GAME build 2545.
}

escrow_ignore {
    'stream/*/*.*',
    'config.lua',
    'patches/*.lua',
    'elevators/*.lua',
    'gta5.meta',
    'doortuning.ymt',
    'heightmap.dat',
    'audio/*.*'
}
dependency '/assetpacks'





