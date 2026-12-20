execute store success score @s counter2 run function ut:_api/is_owner_interacting with entity @s item.components."minecraft:custom_data"
execute if score @s counter2 matches 0 run return fail

scoreboard players set @s counter4 0
scoreboard players set @s counter5 40
tag @s add tick

function ut:blocks/perfect_experience_crystal_block/action-0
