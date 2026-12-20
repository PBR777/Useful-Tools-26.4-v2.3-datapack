scoreboard players operation @s counter5 += @s counter
execute if score @s counter5 matches ..-1 run function ut:multi-blocks/xp_generator/_src/xp_reset

scoreboard players add $i value 1
execute if score $i value matches ..149 run function ut:multi-blocks/xp_generator/_src/get_xp_loop
