data modify storage ut:temp c.x set from entity @s LastDeathLocation.pos[0]
data modify storage ut:temp c.y set from entity @s LastDeathLocation.pos[1]
data modify storage ut:temp c.z set from entity @s LastDeathLocation.pos[2]
data modify storage ut:temp c.level set from entity @s LastDeathLocation.dimension
function ut:_api/tp_level with storage ut:temp c
data remove storage ut:temp c

effect give @s resistance 5 4
effect give @s strength 10 4
execute at @s run particle end_rod ~ ~0.5 ~ 0 0 0 0.3 64
execute at @s run playsound block.lava.extinguish player @a
execute at @s run playsound block.portal.travel player @a

function ut:_api/change_item_count {count:-1}