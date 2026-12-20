execute store result score @s counter4 run function ut:items/xp_extractor/api/get_offhand_xp
function ut:items/xp_extractor/api/set_offhand_xp {value: 0}
return run scoreboard players get @s counter4
