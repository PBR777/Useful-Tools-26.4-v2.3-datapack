tag @s add update
tag @s add inputing
$scoreboard players add @s counter2 $(value2)
execute if score @s counter2 matches 0.. run return 1

# Full
scoreboard players set @s counter 2147483647
scoreboard players set @s counter2 2147483647
return fail
