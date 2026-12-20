execute as @e[tag=tick.8,tag=tick,type=item_display] at @s if loaded ~ ~ ~ run function ut:tick_head
execute as @e[tag=cutter.entity,type=marker] at @s if loaded ~ ~ ~ run function ut:blocks/cutter/tick-8

schedule function ut:cd/cd8 8
