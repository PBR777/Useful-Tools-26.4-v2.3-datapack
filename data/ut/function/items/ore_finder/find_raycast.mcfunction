tp ~ ~ ~
execute if predicate ut:under_zero run return fail
execute if entity @s[tag=lvl-1] if block ~ ~ ~ #coal_ores run scoreboard players add @s counter 1
execute if entity @s[tag=lvl-2] run function ut:items/ore_finder/lvl-2
execute if entity @s[tag=lvl-3] run function ut:items/ore_finder/lvl-3
execute if entity @s[tag=lvl-4] if block ~ ~ ~ ancient_debris run scoreboard players add @s counter9 1
execute positioned ~ ~-1 ~ run function ut:items/ore_finder/find_raycast
