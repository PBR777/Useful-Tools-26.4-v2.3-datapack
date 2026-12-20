playsound block.metal.break block @a
particle block{block_state:"iron_block"} ~ ~ ~ 0.3 0.3 0.3 0 32
particle block{block_state:"obsidian"} ~ ~ ~ 0.3 0.3 0.3 0 32

execute if score @s counter7 matches 0 run return 1

execute store result storage ut:temp h.value int 1.0 run scoreboard players get @s counter7
function ut:blocks/xp_creator/spawn_singularity with storage ut:temp h
data remove storage ut:temp h
return 2
