tag @s add control_wand.controller
execute as @e[tag=control_wand.victim] at @s if loaded ~ ~ ~ \
                                             if score @s UUID.0 = @p[tag=control_wand.controller] UUID.0 \
                                             if score @s UUID.1 = @p[tag=control_wand.controller] UUID.1 \
                                             if score @s UUID.2 = @p[tag=control_wand.controller] UUID.2 \
                                             if score @s UUID.3 = @p[tag=control_wand.controller] UUID.3 run tag @s add control_wand.target

execute unless entity @n[tag=control_wand.target] run return run function ut:items/op_things/control_wand/cannot_find

execute store result score @s counter run data get entity @s SelectedItemSlot 2.0
scoreboard players add @s counter 3
execute store result storage ut:temp a.distance int 1.0 run scoreboard players get @s counter

execute as @n[tag=control_wand.target] run function ut:items/op_things/control_wand/tp with storage ut:temp a
data remove storage ut:temp a

tag @n[tag=control_wand.target] remove control_wand.target
tag @s remove control_wand.controller