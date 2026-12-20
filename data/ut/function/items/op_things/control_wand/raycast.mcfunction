particle enchanted_hit

scoreboard players add @s counter2 1
execute unless block ~ ~ ~ #ut:no_hitbox run scoreboard players set @s counter2 2147483647
execute positioned ~-0.5 ~-0.5 ~-0.5 if entity @n[dx=0,type=!#ut:isnt_mob,tag=!User,tag=!control_wand.victim] run function ut:items/op_things/control_wand/tag_add

execute if score @s counter2 matches 96.. run return fail
execute positioned ^ ^ ^0.333 run function ut:items/op_things/control_wand/raycast
