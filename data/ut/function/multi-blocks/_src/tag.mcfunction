$tag @s add multi-block.part.$(uuid0)-$(uuid1)-$(uuid2)-$(uuid3)
data modify entity @s item.components."minecraft:custom_data"."multi-block" merge from storage ut:return uuid
