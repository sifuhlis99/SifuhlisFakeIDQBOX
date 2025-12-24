fx_version 'cerulean'
game 'gta5'

author 'Sifuhlis'
description 'QBOX Fake ID Card system with integration for qbx_idcard'
lua54 'yes'

shared_scripts {
	'config.lua'
}

client_scripts {
	'@ox_lib/init.lua',
    'client/main.lua'
}

server_scripts {
    'server/main.lua' 
}
