function ut:multi-blocks/xp_storage/_api/add_xp with storage ut:temp u.item
scoreboard players remove @s counter4 1
execute if score @s counter4 matches 1.. run function ut:multi-blocks/xp_storage/store_loop