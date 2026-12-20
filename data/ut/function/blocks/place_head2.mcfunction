$execute unless block ~ ~ ~ $(place_on) run return run function ut:blocks/place_fail {id: $(id)}

$tag @s add $(id)
$tag @s add $(id).main
tag @s add block.main
tag @s add ut.block
$data modify entity @s CustomName set value "$(id)"
data modify entity @s item.id set value "ghast_spawn_egg"
$data modify entity @s item.components."minecraft:custom_model_data".strings set value ["ut:$(id)"]

tag @s add block.build
$function ut:blocks/$(id)/place
tag @s remove block.build

$data modify entity @s item.components."minecraft:custom_data".id set value "$(id)"

data modify entity @s item.components."minecraft:custom_data".block_pos set value [I;0,0,0]
data modify entity @s item.components."minecraft:custom_data".block_pos[0] set from entity @s Pos[0]
data modify entity @s item.components."minecraft:custom_data".block_pos[1] set from entity @s Pos[1]
data modify entity @s item.components."minecraft:custom_data".block_pos[2] set from entity @s Pos[2]

execute if entity @s[tag=block.no_hitbox] run return fail
tag @s add block

execute if entity @s[tag=block.water_logable] at @s if block ~ ~ ~ water[level=0] run return run setblock ~ ~ ~ barrier[waterlogged=true] destroy
execute at @s run setblock ~ ~ ~ barrier destroy
