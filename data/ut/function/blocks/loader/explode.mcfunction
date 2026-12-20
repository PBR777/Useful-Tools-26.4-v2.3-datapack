setblock ~ ~ ~ air destroy
function ut:_lib/explode {power:5b}
tag @s add block.no_hitbox
playsound block.beacon.deactivate block @a ~ ~ ~ 1.8
kill
