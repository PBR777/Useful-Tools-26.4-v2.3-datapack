# x, z
scoreboard players set $i counter 0
scoreboard players set $i counter2 0

execute store result score $sizeX value run data get storage ut:temp multi-block.sizeX
execute store result score $sizeZ value run data get storage ut:temp multi-block.sizeZ

execute align xyz rotated as @n[type=item_display,dx=0] run tp @s ~ ~ ~ ~ ~
$tp ^$(dx) ^$(dy) ^$(dz)

execute at @s align xyz positioned ~0.25 ~0.25 ~0.25 run function ut:multi-blocks/_src/detect_loop
kill
