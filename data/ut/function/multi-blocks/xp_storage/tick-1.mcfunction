execute on vehicle if entity @s[tag=update] run function ut:multi-blocks/xp_storage/_api/update_monitor

execute if score @s counter2 matches ..33554432 run return 0
execute store result storage ut:temp c.count int 0.0000000298023224015731 run scoreboard players get @s counter2
execute positioned ^ ^ ^-7 run function ut:multi-blocks/xp_storage/particle with storage ut:temp c
data remove storage ut:temp c
