execute unless block ~ ~ ~ #ut:no_hitbox run return fail
scoreboard players add @s counter 1
execute if score @s counter > @s counter2 run return fail
tp ^ ^ ^0.333 
execute at @s run function ut:items/ore_finder/looking_raycast
