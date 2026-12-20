# This
function ut:blocks/xp_creator/api/update_each
function ut:multi-blocks/xp_generator/_api/set_block_efficiency {value: 30000}

# Build Part
execute summon item_display run function ut:_api/build_block_part {id:"xp_multiplier",part:"wave"}

playsound block.metal.place block @a
