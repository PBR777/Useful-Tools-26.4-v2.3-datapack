# For debugging
# tellraw @a [{nbt: "Pos[0]", entity: "@s"}, ", ", {nbt: "Pos[1]", entity: "@s"}, ", ", {nbt: "Pos[2]", entity: "@s"}, ", "]

data modify storage ut:temp multi-block.block set from storage ut:temp multi-block.blocks[-1]
execute store result score $i value run function ut:multi-blocks/_src/detect_block with storage ut:temp multi-block

# 任意分块不匹配
execute if score $i value matches 0 run return run function ut:multi-blocks/_src/detect_fail with storage ut:temp multi-block

data remove storage ut:temp multi-block.blocks[-1]
# 所有方块匹配

execute unless data storage ut:temp multi-block.blocks[-1] run return 1

# next
tp ^1 ^ ^
scoreboard players add $i counter 1

execute if score $i counter >= $sizeX value at @s run function ut:multi-blocks/_src/reset_x with storage ut:temp multi-block

execute at @s run return run function ut:multi-blocks/_src/detect_loop
