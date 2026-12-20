tag @s remove update
execute if entity @s[tag=inputing] run function ut:multi-blocks/xp_storage/_src/inputing

execute store result storage ut:temp b.process float 0.0000000004656612875245797 run scoreboard players get @s counter
execute on passengers if entity @s[tag=multi-block.xp_storage.process_bar_blue] run function ut:multi-blocks/xp_storage/_api/set_process_bar with storage ut:temp b
execute store result storage ut:temp b.process float 0.0000000004656612875245797 run scoreboard players get @s counter2
execute on passengers if entity @s[tag=multi-block.xp_storage.process_bar_red] run function ut:multi-blocks/xp_storage/_api/set_process_bar with storage ut:temp b

execute on passengers if entity @s[tag=multi-block.xp_storage.num] at @s run function ut:multi-blocks/xp_storage/_api/set_text
scoreboard players operation @s counter4 = @s counter2
scoreboard players add @s counter4 330382100
execute if score @s counter4 matches ..0 run scoreboard players set @s counter4 2147483647
execute store result storage ut:temp b.scale float 0.000000003026798368909768 run scoreboard players get @s counter4
execute on passengers if entity @s[tag=multi-block.xp_storage.center] run function ut:multi-blocks/xp_storage/_api/set_scale with storage ut:temp b
data remove storage ut:temp b

execute at @s on passengers if entity @s[tag=multi-block.xp_storage.particle] run scoreboard players operation @s counter2 = @n[tag=multi-block.xp_storage.main,type=item_display,distance=..0.5] counter2

execute if score @s counter2 matches ..33554432 run return run execute on passengers if entity @s[tag=multi-block.xp_storage.state_text] run function ut:multi-blocks/xp_storage/_src/state-0
execute on passengers if entity @s[tag=multi-block.xp_storage.state_text] run function ut:multi-blocks/xp_storage/_src/state-1
