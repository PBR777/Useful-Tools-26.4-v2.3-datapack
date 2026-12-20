function ut:multi-blocks/_api/cd_tag {cd:1}
function ut:multi-blocks/xp_generator/find_xp_storage

execute positioned ^ ^ ^-2 positioned ~-1 ~-1 ~-1 align xyz as @e[tag=multi-block.xp_generator.has_efficiency,type=item_display,dx=2,dy=2,dz=2] run data modify entity @s brightness set value {sky: 15, block: 15}

execute as @p[tag=InteractingPlayer] run advancement grant @s[advancements={ut:xp_generation/root=true}] only ut:xp_generation/build_xp_generator
