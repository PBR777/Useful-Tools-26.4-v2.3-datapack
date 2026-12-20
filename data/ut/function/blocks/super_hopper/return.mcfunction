execute as @p[tag=Placer] if entity @s[gamemode=!creative] run loot give @s loot ut:blocks/super_hopper
tag @s add block.no_hitbox
kill
