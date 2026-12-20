tag @s remove xp_multiplier.main
function ut:blocks/xp_creator/api/update_each

playsound block.metal.break block @a
particle block{block_state:"green_stained_glass"} ~ ~ ~ 0.3 0.3 0.3 0 64
return 1
