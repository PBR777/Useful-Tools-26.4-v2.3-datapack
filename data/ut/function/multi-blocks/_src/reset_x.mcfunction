# x = 0, z += 1
scoreboard players set $i counter 0
scoreboard players add $i counter2 1
$tp ^-$(sizeX) ^ ^1

execute if score $i counter2 < $sizeZ value run return 0

# z = 0, y += 1
scoreboard players set $i counter2 0
$execute at @s run tp ^ ^1 ^-$(sizeZ)
