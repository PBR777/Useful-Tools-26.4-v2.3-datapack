execute if block ~ ~1 ~ barrier run return run function ut:blocks/digger/return

# This
data modify entity @s transformation set value [1.305f,0.0f,0.0f,0.0f,0.0f,1.305f,0.0f,0.0f,0.0f,0.0f,1.305f,0.0f,0.0f,0.0f,0.0f,1.0f]
function ut:_lib/cd_tag {cd:1200}

# Build Part
execute summon item_display run function ut:_lib/build_block_part {id:"digger", part:"beam"}


tp @s ~ ~1 ~
playsound block.anvil.place block @a ~ ~ ~ 1 0.5
