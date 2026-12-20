execute store result storage ut:temp a.value int 1.0 run scoreboard players get @s counter
execute as @p[tag=Miner] run function ut:_api/give_xp with storage ut:temp a
data remove storage ut:temp a

playsound block.stone.break block @a
particle block{block_state:"iron_block"} ~ ~ ~ 0.3 0.3 0.3 0 64
return 1