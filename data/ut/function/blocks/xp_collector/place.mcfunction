# This
function ut:blocks/xp_collector/api/update_value
function ut:_lib/cd_tag {cd:1200}

# Build Part
execute summon item_display run function ut:_lib/build_block_part {id:"xp_collector", part:"bottle"}

playsound block.stone.place block @a
