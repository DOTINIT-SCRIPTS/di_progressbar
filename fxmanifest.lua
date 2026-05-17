fx_version 'cerulean'
game 'gta5'

author 'DOTINIT SCRIPTS'
description 'A progress bar script for FiveM, allowing you to create custom progress bars for various actions in the game.'
version '1.0.0'

ui_page 'web/index.html'

files {
    'web/index.html',
    'web/styles.css',
    'web/script.js'
}

client_scripts {
    'client.lua'
}

exports {
    'ProgressBar'
}
