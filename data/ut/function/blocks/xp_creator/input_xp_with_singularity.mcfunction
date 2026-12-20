execute store result score @s counter2 as @p[tag=InteractingPlayer] run data get entity @s equipment.offhand.components."minecraft:custom_data".value
function ut:blocks/xp_creator/add_xp

execute as @p[tag=InteractingPlayer] run function ut:_api/change_offhand_item_count {count: -1}

function ut:blocks/xp_creator/title