$execute as @p[tag=InteractingPlayer] if data entity @s {UUID:$(owner)} run return 1
execute as @p[tag=InteractingPlayer] if entity @s[gamemode=creative] run return 0
return fail