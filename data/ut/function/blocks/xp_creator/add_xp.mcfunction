# counter3 -> Count of Xp Multiplier
# counter7 -> Base Experience
# counter8 -> Base Experience / 100
# counter9 -> Final Experience
# counter2 -> Input Experience
# counter6 -> Const 100
scoreboard players set @s counter6 100

scoreboard players operation @s counter7 += @s counter2
execute if score @s counter7 matches 10000001.. run return run function ut:blocks/xp_creator/flow
execute if score @s counter7 matches ..0 run return run function ut:blocks/xp_creator/flow

scoreboard players operation @s counter8 = @s counter7
scoreboard players operation @s counter8 /= @s counter6

execute store result storage ut:temp d.size float 0.0000002 run scoreboard players get @s counter7
execute on passengers run function ut:blocks/xp_creator/change_size with storage ut:temp d
data remove storage ut:temp d

# Calculate
function ut:blocks/xp_creator/api/update_value

playsound entity.player.levelup block @a
particle portal ~ ~ ~ 0 0 0 1 256 force

execute if score @s counter7 matches ..1666665 run return fail
execute if score @s counter7 matches 1666666..3333332 on passengers run return run data modify entity @s[tag=xp_creator.orb] item.components."minecraft:custom_model_data".strings set value ["ut:xp_orb_1"]
execute if score @s counter7 matches 3333333..4999999 on passengers run return run data modify entity @s[tag=xp_creator.orb] item.components."minecraft:custom_model_data".strings set value ["ut:xp_orb_2"]
execute if score @s counter7 matches 5000000..6666665 on passengers run return run data modify entity @s[tag=xp_creator.orb] item.components."minecraft:custom_model_data".strings set value ["ut:xp_orb_3"]
execute if score @s counter7 matches 6666666..8333332 on passengers run return run data modify entity @s[tag=xp_creator.orb] item.components."minecraft:custom_model_data".strings set value ["ut:xp_orb_4"]
                                                         execute on passengers run data modify entity @s[tag=xp_creator.orb] item.components."minecraft:custom_model_data".strings set value ["ut:xp_orb_5"]
