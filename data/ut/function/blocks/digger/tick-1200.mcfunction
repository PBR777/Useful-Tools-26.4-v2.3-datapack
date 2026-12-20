particle dust{scale:1,color:[0,0,1]} ~ ~1 ~ 0.3 0.3 0.3 0 30
playsound block.beacon.activate block @a

execute positioned ~ ~1 ~ if function ut:_api/is_storage run return run function ut:blocks/digger/insert
function ut:blocks/digger/loot
