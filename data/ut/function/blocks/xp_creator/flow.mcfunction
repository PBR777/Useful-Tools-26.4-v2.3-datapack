scoreboard players set @s counter7 10000000
scoreboard players set @s counter8 100000

function ut:blocks/xp_creator/api/update_value

execute on passengers run function ut:blocks/xp_creator/change_size {size: 2.0f}
execute on passengers if entity @s[tag=xp_creator.orb] run data modify entity @s item.components."minecraft:custom_model_data".strings set value ["ut:xp_orb_5"]

advancement grant @p[tag=InteractingPlayer] only ut:connect_1_creater_to_16_multipliers

particle portal ~ ~ ~ 0 0 0 1 256 force
playsound entity.enderman.stare block @a
playsound entity.zombie.break_wooden_door block @a
playsound block.beacon.deactivate block @a
