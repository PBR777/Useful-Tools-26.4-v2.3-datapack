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
scoreboard players set @s counter 0

$execute positioned ^-1 ^ ^ if block ~ ~ ~ barrier if entity @n[type=item_display,tag=$(id).main,dx=0] run scoreboard players add @s counter 1
$execute positioned ^1 ^ ^ if block ~ ~ ~ barrier if entity @n[type=item_display,tag=$(id).main,dx=0] run scoreboard players add @s counter 2
$execute positioned ^ ^1 ^ if block ~ ~ ~ barrier if entity @n[type=item_display,tag=$(id).main,dx=0] run scoreboard players add @s counter 4
$execute positioned ^ ^-1 ^ if block ~ ~ ~ barrier if entity @n[type=item_display,tag=$(id).main,dx=0] run scoreboard players add @s counter 8
$execute positioned ^ ^ ^-1 if block ~ ~ ~ barrier if entity @n[type=item_display,tag=$(id).main,dx=0] run scoreboard players add @s counter 16
$execute positioned ^ ^ ^1 if block ~ ~ ~ barrier if entity @n[type=item_display,tag=$(id).main,dx=0] run scoreboard players add @s counter 32

execute store result storage ut:temp model_data.index int 1.0 run scoreboard players get @s counter
function ut:_api/connectable_block/set_model with storage ut:temp model_data
