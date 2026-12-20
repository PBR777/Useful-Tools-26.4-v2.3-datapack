# @Param: id, count, xp, result
$execute unless score @s counter2 matches $(xp).. run return fail
$execute store success score @s counter5 run function ut:multi-blocks/xp_storage/_src/item_detect {id: "$(id)", count: $(count)}
execute if score @s counter5 matches 0 run return fail
$loot insert ~ ~-16 ~ loot $(result)
$scoreboard players remove @s counter2 $(xp)
tag @s add update
return 1
