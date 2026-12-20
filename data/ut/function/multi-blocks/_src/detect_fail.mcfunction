$function ut:multi-blocks/$(id)/build_fail

execute align xyz run tp ~ ~ ~

function ut:_lib/store_pos
data modify storage ut:temp pos.id set from storage ut:temp multi-block.blocks[-1]
data modify storage ut:temp pos.multi-block_id set from storage ut:temp multi-block.id
data modify storage ut:temp pos.Pos set from entity @s Pos

function ut:multi-blocks/_src/detect_fail_title

# Particle
execute at @n[type=item_display,distance=..128,tag=multi-block.detect_main] run function ut:multi-blocks/_src/detect_fail_particle with entity @s
execute align xyz positioned ~0.5 ~ ~0.5 run function ut:multi-blocks/_src/detect_fail_particle2

execute as @n[type=item_display,distance=..128,tag=multi-block.detect_main] \
        run data modify entity @s item.components."minecraft:custom_data"."multi-block".failure_block set from storage ut:temp pos

return fail
