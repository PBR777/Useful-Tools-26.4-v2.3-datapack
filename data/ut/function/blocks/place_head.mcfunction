execute if entity @n[type=!#ut:cannot_blocked_placing,dx=0] run return run function ut:blocks/place_fail with entity @s data
execute if entity @n[type=item_display,tag=ut.block,dx=0] run return run function ut:blocks/place_fail with entity @s data
execute unless data entity @s data.place_on run data modify entity @s data.place_on set value "#replaceable"

execute positioned ~0.5 ~0.5 ~0.5 summon item_display run function ut:blocks/place_head2 with entity @n[type=marker,tag=block.placing] data
kill
