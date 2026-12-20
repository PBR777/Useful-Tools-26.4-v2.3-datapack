setblock ~ ~ ~ air
data modify entity @s item.components."minecraft:custom_model_data".strings set value ["ut:perfect_experience_crystal_block/triggered"]
particle white_smoke ~ ~ ~ 0.15 0.15 0.15 0 16 normal @p[tag=InteractingPlayer]
playsound entity.player.teleport block @p[tag=InteractingPlayer]
