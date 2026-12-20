tag @s remove multi-block.part
$tag @s remove multi-block.part.$(uuid0)-$(uuid1)-$(uuid2)-$(uuid3)
$tag @s remove multi-block.$(id)
$tag @s remove multi-block.$(id).part
data remove entity @s item.components."minecraft:custom_data"."multi-block"
execute if entity @s[tag=multi-block.tick] run tag @s remove multi-block.tick

execute unless entity @s[tag=multi-block.main] run return 1

# 是结构主方块时
tag @s remove multi-block.main
$tag @s remove multi-block.$(id).main
$execute at @s run function ut:multi-blocks/$(id)/break_down
function ut:_lib/remove_block_action
execute on passengers if entity @s[tag=multi-block.main.part] run kill

# 记录被破坏的方块

execute positioned ~ ~ ~ align xyz summon marker run function ut:multi-blocks/_src/store_pos_and_kill

execute align xyz \
        run data modify storage ut:temp pos.id \
        set from entity @n[type=item_display,dx=0,tag=block.main] item.components."minecraft:custom_data".id

data modify storage ut:temp pos.multi-block_id set from entity @s item.components."minecraft:custom_data".multi-block.id

data modify storage ut:temp pos.Pos set value [0.0, 0.0, 0.0]
data modify storage ut:temp pos.Pos[0] set from storage ut:temp pos.x
data modify storage ut:temp pos.Pos[1] set from storage ut:temp pos.y
data modify storage ut:temp pos.Pos[2] set from storage ut:temp pos.z

data modify entity @s item.components."minecraft:custom_data"."multi-block".failure_block set from storage ut:temp pos
