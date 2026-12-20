# D, U, N, S, W, E -> Down, Up, North, South, West, East
# N -> Negative Z, W -> Negative X
# S -> Positive Z, E -> Positive X
# U -> Positive Y, D -> Negative Y
#
#             U  N            
#             | /             
#             |/              
#     W-------+-------E       
#            /|               
#           / |               
#          S  D               
#
scoreboard players set @s counter 1

$tag @e[type=item_display,distance=..1.2,tag=$(id).main] add target

execute positioned ^-1 ^ ^ if block ~ ~ ~ barrier if entity @n[type=item_display,distance=...01,tag=target] run scoreboard players add @s counter 1
execute positioned ^1 ^ ^ if block ~ ~ ~ barrier if entity @n[type=item_display,distance=...01,tag=target] run scoreboard players add @s counter 2
execute positioned ^ ^1 ^ if block ~ ~ ~ barrier if entity @n[type=item_display,distance=...01,tag=target] run scoreboard players add @s counter 4
execute positioned ^ ^-1 ^ if block ~ ~ ~ barrier if entity @n[type=item_display,distance=...01,tag=target] run scoreboard players add @s counter 8
execute positioned ^ ^ ^-1 if block ~ ~ ~ barrier if entity @n[type=item_display,distance=...01,tag=target] run scoreboard players add @s counter 16
execute positioned ^ ^ ^1 if block ~ ~ ~ barrier if entity @n[type=item_display,distance=...01,tag=target] run scoreboard players add @s counter 32

tag @e[type=item_display,distance=..1.2,tag=target] remove target

execute store result entity @s item.components."minecraft:custom_model_data".floats[0] int 1 run scoreboard players get @s counter
