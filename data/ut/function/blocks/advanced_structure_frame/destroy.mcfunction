setblock ~ ~ ~ air
tag @s remove advanced_structure_frame.main
function ut:_api/connectable_block/connecting {id:"advanced_structure_frame"}

playsound block.metal.break block @a ~ ~ ~ 1 0.8
particle block{block_state:"purple_concrete"} ~ ~ ~ 0.3 0.3 0.3 0 64
return 1