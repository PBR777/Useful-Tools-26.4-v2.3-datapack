tag @s add update
$scoreboard players remove @s counter2 $(value2)
execute if score @s counter2 matches 0.. run return 1

# Full
scoreboard players set @s counter 0
scoreboard players set @s counter2 0
return fail
