$scoreboard players set @s counter8 $(value)
$execute if score @s counter8 matches 1..32767 run return run summon experience_orb ~ ~ ~ {Value: $(value)}
$xp add @s $(value)
