execute if entity @p[gamemode=!creative] if entity @s[tag=spike.normal] run loot spawn ~ ~ ~ loot ut:blocks/spike
execute if entity @p[gamemode=!creative] if entity @s[tag=spike.diamond] run loot spawn ~ ~ ~ loot ut:blocks/diamond_spike
playsound block.stone.break block @a
kill
return 1