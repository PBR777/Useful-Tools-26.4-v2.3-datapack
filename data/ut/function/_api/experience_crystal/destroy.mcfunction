execute store success score @s counter7 run function ut:_api/is_owner_mining with entity @s item.components."minecraft:custom_data"
$execute if score @s counter7 matches 0 run return run function ut:blocks/$(id)/destroy_fail

tag @s add block.no_drop

$execute as @p[tag=Miner] if entity @s[gamemode=!creative] at @s run loot spawn ~ ~ ~ loot ut:blocks/$(id)
execute at @p[tag=Miner] align xyz as @e[type=item,dx=0] run function ut:_api/experience_crystal/on_item_drop

playsound block.glass.break block @a ~ ~ ~ 1 0.8
particle end_rod ~ ~ ~ 0 0 0 0.05 32 force
particle portal ~ ~ ~ 0 0 0 3 256 force
$particle block{block_state:"$(color)_stained_glass"} ~ ~ ~ 0.3 0.3 0.3 0 64

$function ut:blocks/$(id)/destroy_successfully

return 1
