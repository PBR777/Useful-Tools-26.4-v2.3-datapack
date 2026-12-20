$execute positioned $(x) $(y) $(z) align xyz \
        if entity @n[type=item_display,dx=0,tag=$(id).main,tag=block.main] \
        run return 0

# Fail
scoreboard players set @s value 0

data modify storage ut:temp pos set from entity @s item.components."minecraft:custom_data"."multi-block".failure_block
function ut:multi-blocks/_src/detect_fail_title

# Particle
function ut:multi-blocks/_src/detect_fail_particle with storage ut:temp pos

function ut:_lib/tp with storage ut:temp pos
execute at @s run function ut:multi-blocks/_src/detect_fail_particle2
tp ~ ~ ~
