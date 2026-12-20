execute as @e[tag=tick.20,tag=tick,type=item_display] at @s if loaded ~ ~ ~ run function ut:tick_head

execute as @a at @s run function ut:items/player_tick
schedule function ut:cd/cd20 20
