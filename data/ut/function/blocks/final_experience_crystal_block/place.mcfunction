# This
function ut:_lib/set_owner
function ut:multi-blocks/xp_generator/_api/set_block_efficiency {value:80000000}
playsound block.glass.place block @a

return 0
# Build Part
execute summon interaction run function ut:_lib/build_block_part {id:"final_experience_crystal_block", part:"protecting_entity"}

# Protect ut Blocks
execute positioned ~-4.5 ~ ~-4.5 run tag @e[tag=block.main,type=item_display,dx=8,dy=1023,dz=8] add block.protecting
