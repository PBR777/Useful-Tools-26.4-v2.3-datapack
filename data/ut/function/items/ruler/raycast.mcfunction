execute unless block ~ ~ ~ #ut:no_hitbox run return fail
particle dust{scale: 1, color: [1.0, 1.0, 0.0]} ~ ~ ~ 0 0 0 0 1 force
scoreboard players add @s counter3 1
scoreboard players add @s counter 1

execute if block ~ ~ ~ #ut:no_hitbox if score @s counter matches 384 run scoreboard players set @s counter3 -3
execute if score @s counter matches ..383 positioned ^ ^ ^0.3333333 run function ut:items/ruler/raycast
