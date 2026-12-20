execute store result score @s counter run data get entity @s Value
scoreboard players operation $tmp counter2 += @s counter
particle smoke ~ ~ ~ 0.1 0.1 0.1 0 4
playsound entity.experience_orb.pickup player @a ~ ~ ~ 0.1
kill
