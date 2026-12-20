tp ~ ~ ~
execute at @s unless block ~ ~ ~ #ut:no_hitbox run return fail
scoreboard players add @s counter 1

execute if score @s counter <= @s counter2 positioned ^ ^ ^0.33333333 run function ut:items/wrench/raycast
