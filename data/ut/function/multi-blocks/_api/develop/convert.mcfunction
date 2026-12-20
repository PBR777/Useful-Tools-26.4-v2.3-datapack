execute unless entity 05acbcba-ffff-3457-05c0-f32e0f315e49 run return run function ut:multi-blocks/_src/convert_fail

scoreboard players set $i value 0
scoreboard players set $i counter 0
scoreboard players set $i counter2 0

execute store result score $sizeX value run data get storage ut:temp selectedArea.sizeX
execute store result score $sizeZ value run data get storage ut:temp selectedArea.sizeZ
execute store result score $sizeY value run data get storage ut:temp selectedArea.sizeY

scoreboard players operation $EndIndex value = $sizeX value
scoreboard players operation $EndIndex value *= $sizeZ value
scoreboard players operation $EndIndex value *= $sizeY value

execute as 05acbcba-ffff-3457-05c0-f32e0f315e49 at @s run function ut:multi-blocks/_src/convert_loop

function ut:multi-blocks/_src/convert_finish with storage ut:temp
return 1
