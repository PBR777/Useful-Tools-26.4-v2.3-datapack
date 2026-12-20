function ut:multi-blocks/_src/tag with storage ut:return uuid
$tag @s add multi-block.$(id)
$tag @s add multi-block.$(id).part
$data modify entity @s item.components."minecraft:custom_data"."multi-block".id set value "$(id)"
tag @s remove multi-block.detect_part
tag @s add multi-block.part
