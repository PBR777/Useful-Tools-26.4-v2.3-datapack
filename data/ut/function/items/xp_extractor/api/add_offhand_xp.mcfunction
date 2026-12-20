execute unless predicate ut:handheld/offhand/xp_extractor run return fail
execute if predicate ut:handheld/offhand/xp_extractor_full run return fail

execute store result score @s counter7 run function ut:items/xp_extractor/api/get_offhand_xp
$scoreboard players add @s counter7 $(value)
execute if score @s counter7 matches ..-1 run scoreboard players set @s counter7 2147483647

execute store result storage ut:temp i.value int 1.0 run scoreboard players get @s counter7
function ut:items/xp_extractor/api/set_offhand_xp with storage ut:temp i
data remove storage ut:temp i
