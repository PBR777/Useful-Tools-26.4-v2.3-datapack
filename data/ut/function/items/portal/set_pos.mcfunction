item replace entity @s container.0 from entity @p[tag=User] weapon.mainhand

data modify entity @s item.components."minecraft:custom_data".pos_storage.x set from entity @s Pos[0]
data modify entity @s item.components."minecraft:custom_data".pos_storage.y set from entity @s Pos[1]
data modify entity @s item.components."minecraft:custom_data".pos_storage.z set from entity @s Pos[2]
data modify entity @s item.components."minecraft:custom_data".pos_storage.level set from entity @p[tag=User] Dimension
function ut:items/portal/set_lore with entity @s item.components."minecraft:custom_data".pos_storage

data modify entity @s item.components."minecraft:custom_data".pos_storage.isLocated set value true
data modify entity @s item.components."minecraft:enchantment_glint_override" set value true

item replace entity @p[tag=User] weapon.mainhand from entity @s container.0
kill
