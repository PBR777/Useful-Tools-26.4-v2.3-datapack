execute at @e[tag=xp_multiplier.main,type=item_display,distance=..8] run function ut:_api/particle_to_block with entity @s item.components."minecraft:custom_data"

execute if entity @p[tag=InteractingPlayer,predicate=ut:handheld/offhand/xp_singularity] run return run function ut:blocks/xp_creator/input_xp_with_singularity

scoreboard players reset @s counter2
execute store result score @s counter2 as @p[tag=InteractingPlayer] if predicate ut:handheld/offhand/xp_extractor run function ut:blocks/xp_creator/get-reset_extrator_xp
execute if score @s counter2 matches 1.. run function ut:blocks/xp_creator/add_xp

function ut:blocks/xp_creator/title
execute if score @s counter3 matches 16.. run advancement grant @p[tag=InteractingPlayer] only ut:connect_1_creater_to_16_multipliers
