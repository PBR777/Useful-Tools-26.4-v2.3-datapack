scoreboard players reset $tmp counter2
execute as @e[type=experience_orb,distance=..5,limit=32] at @s run function ut:blocks/xp_collector/store_xp
execute on vehicle run scoreboard players operation @s counter += $tmp counter2
