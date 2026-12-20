execute unless data entity @p[tag=Placer] equipment.offhand run return run function ut:blocks/display_box/get_item_fail

data modify entity @s transformation set value [0.5f,0.0f,0.0f,0.0f,0.0f,0.5f,0.0f,0.0f,0.0f,0.0f,0.5f,0.0f,0.0f,0.0f,0.0f,1.0f]
data modify entity @s teleport_duration set value 51

item replace entity @s container.0 from entity @p[tag=Placer] weapon.offhand
execute as @p[tag=Placer] run advancement grant @s[predicate=ut:handheld/offhand/display_box] only ut:box_in_box
item replace entity @p[tag=Placer] weapon.offhand with air

advancement grant @p[tag=Placer] only ut:place_display_box
