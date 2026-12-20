tag @s add update
tag @s add inputing
$scoreboard players add @s counter $(value)
execute if score @s counter matches 0.. run return 1

# Add 1 to counter 2
scoreboard players add @s counter 2147483647
scoreboard players add @s counter 1
scoreboard players add @s counter2 1
execute if score @s counter2 matches 0.. run return 2

# Full
scoreboard players set @s counter 2147483647
scoreboard players set @s counter2 2147483647
return fail
