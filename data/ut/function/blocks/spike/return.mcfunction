execute if entity @s[tag=!spike.diamond] as @p[tag=Placer] if entity @s[gamemode=!creative] run loot give @s loot ut:blocks/spike
execute if entity @s[tag=spike.diamond] as @p[tag=Placer] if entity @s[gamemode=!creative] run loot give @s loot ut:blocks/diamond_spike
tag @s add block.no_hitbox
kill