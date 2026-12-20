execute store success score @s counter2 run function ut:_lib/experience_crystal/destroy {id:"experience_crystal_block",color:"green"}
execute if score @s counter2 matches 1 run return 1

execute store success score @s counter2 as @p[tag=Miner] if entity @s[gamemode=creative]
execute if score @s counter2 matches 1 run scoreboard players set @s counter7 2147483647
execute if score @s counter8 matches ..19 run return run function ut:blocks/experience_crystal_block/destroy_fail

tag @s add block.no_drop
execute as @p[tag=Miner] if entity @s[gamemode=!creative] run loot give @s loot ut:blocks/experience_crystal_block
playsound block.glass.break block @a ~ ~ ~ 1 0.8
particle end_rod ~ ~ ~ 0 0 0 0.05 32 force
particle portal ~ ~ ~ 0 0 0 3 256 force
particle block{block_state:"green_stained_glass"} ~ ~ ~ 0.3 0.3 0.3 0 64

return 1