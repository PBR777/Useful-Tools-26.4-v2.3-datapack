$execute as @p[tag=Miner] if data entity @s {UUID:$(owner)} run return 1
execute as @p[tag=Miner] if entity @s[gamemode=creative] run return 0
return fail