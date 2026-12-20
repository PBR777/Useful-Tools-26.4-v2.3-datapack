scoreboard players set $result value 0
execute as @e[type=item_display,tag=multi-block.xp_generator.has_efficiency,dx=2,dy=2,dz=2] run function ut:multi-blocks/xp_generator/_src/get_e2
scoreboard players operation @s counter = $result value
