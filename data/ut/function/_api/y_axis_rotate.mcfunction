execute store result score @s counter4 as @p[tag=Placer] run data get entity @s Rotation[0]

execute if score @s counter4 matches -135..-45 run return run data modify entity @s Rotation[0] set value 90.0f
execute if score @s counter4 matches 45..135 run return run data modify entity @s Rotation[0] set value -90f
execute if score @s counter4 matches -45..45 run return run data modify entity @s Rotation[0] set value -180.0f
