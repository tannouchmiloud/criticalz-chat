fx_version 'cerulean'
game 'gta5'
author 'DimeloEli'
lua54 'yes'

ui_page 'html/index.html'

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/callbacks.lua',
    'server/admin.lua',
    'server/main.lua'
}

client_scripts {
    'client/*.lua'
}

shared_scripts {
    'config.lua',
    '@ox_lib/init.lua'
}

files {
    'html/index.html',
    'html/assets/images/blindfold.png',
    'html/assets/css/style.css',
    'html/assets/js/jquery.js',
    'html/assets/js/init.js'
}

escrow_ignore {'client/suggestions.lua', 'config.lua'}
dependency '/assetpacks'
