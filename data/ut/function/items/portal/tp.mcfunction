function ut:_lib/tp_level with entity @s SelectedItem.components."minecraft:custom_data".pos_storage

execute at @s run particle end_rod ~ ~0.5 ~ 0 0 0 0.2 64 force
execute at @s run playsound block.portal.travel player @a
