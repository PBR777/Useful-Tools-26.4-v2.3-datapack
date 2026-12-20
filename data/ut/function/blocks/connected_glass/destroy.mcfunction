setblock ~ ~ ~ air
function ut:_lib/connectable_block/connecting {id:"connected_glass"}

playsound block.glass.break block @a ~ ~ ~ 1 0.8
particle block{block_state:"glass"} ~ ~ ~ 0.3 0.3 0.3 0 64
return 1