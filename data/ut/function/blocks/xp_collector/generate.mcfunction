scoreboard players operation @s counter += @s counter8
execute if score @s counter matches 0 run return 1

scoreboard players set @s[scores={counter=..-1}] counter 2147483647
execute store result storage ut:temp c.value int 1.0 run scoreboard players get @s counter
function ut:blocks/xp_collector/insert_cookie with storage ut:temp c
data remove storage ut:temp c

scoreboard players set @s counter 0
playsound block.dispenser.dispense block @a
