execute store result score @s counter5 as @p[tag=Placer] run data get entity @s Rotation[1]
execute if score @s counter5 matches -90..-45 run return run data modify entity @s Rotation[1] set value 90.0f
execute if score @s counter5 matches 45..90 run return run data modify entity @s Rotation[1] set value -90.0f

function ut:_lib/y_axis_rotate
