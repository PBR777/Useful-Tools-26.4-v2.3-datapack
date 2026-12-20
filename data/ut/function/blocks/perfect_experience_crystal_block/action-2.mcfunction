execute align xyz if entity @n[dx=0,type=!#ut:cannot_blocked_placing] run return fail

scoreboard players set @s counter4 2
data modify entity @s item.components."minecraft:custom_model_data".strings set value ["ut:perfect_experience_crystal_block"]
tag @s remove tick
setblock ~ ~ ~ barrier destroy
playsound block.metal.place block @a
