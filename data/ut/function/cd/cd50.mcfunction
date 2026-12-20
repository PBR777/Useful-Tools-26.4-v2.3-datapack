execute as @e[tag=tick.50,tag=tick,type=item_display] at @s if loaded ~ ~ ~ run function ut:tick_head

execute as @e[type=item_display,tag=block.need_hopper] at @s if loaded ~ ~ ~ unless block ~ ~ ~ hopper run function ut:blocks/destroy with entity @s item.components."minecraft:custom_data"
execute as @e[type=item_display,tag=block.need_block_below] at @s if loaded ~ ~ ~ if block ~ ~-1 ~ #ut:no_hitbox run function ut:blocks/destroy with entity @s item.components."minecraft:custom_data"

schedule function ut:cd/cd50 50
