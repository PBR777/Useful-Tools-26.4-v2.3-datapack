data modify storage ut:temp u.item set from block ~ ~ ~ Items[0].components."minecraft:custom_data"
execute store result score @s counter4 run data get block ~ ~ ~ Items[0].count

function ut:multi-blocks/xp_storage/store_loop

tag @s add update
data remove storage ut:temp u