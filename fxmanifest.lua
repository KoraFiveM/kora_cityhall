fx_version 'cerulean'
name 'kora_cityhall'
game 'gta5'
lua54 'yes'
provide 'qb-cityhall'
use_fxv2_oal 'yes'
author 'Kora'
description 'Allows players to purchase id cards and licenses or change their job'
version '1.0.0'

dependency 'kora_lib'
dependency 'kora_core'
dependency 'kora_target'
dependency 'kora_multijob'

shared_scripts {
    '@kora_lib/init.lua',
    'shared/**.lua'
}

server_script 'server/**.lua'

client_scripts {
    'client/**.lua'
}
files {
    'locales/*.lua'
}

-- kora_qa: Gherkin test scenarios (converted legacy tests), see [kora]/kora_qa/README.md
qa_feature '.workspace/qa/*.feature'

server_script 'server/kora_versioncheck.lua'
