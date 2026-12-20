function ut:multi-blocks/_src/convert_add

# Finish
scoreboard players add $i value 1
execute if score $i value >= $EndIndex value run return 1

# Next
tp ^1 ^ ^
scoreboard players add $i counter 1

execute if score $i counter >= $sizeX value at @s run function ut:multi-blocks/_src/reset_x with storage ut:temp selectedArea

execute at @s run function ut:multi-blocks/_src/convert_loop
