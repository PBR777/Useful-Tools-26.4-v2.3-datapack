# This
execute store success score @s counter run forceload add ~ ~
execute if score @s counter matches 0 run return run function ut:blocks/loader/explode

# Build Part
execute summon item_display run function ut:_lib/build_block_part {id:"loader", part:"sign"}

playsound block.metal.place block @a
