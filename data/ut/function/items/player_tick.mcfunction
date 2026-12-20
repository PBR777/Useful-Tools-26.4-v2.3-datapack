execute if entity @s[tag=opening_glow_eye] run function ut:items/glow_eye/tick
execute if entity @s[tag=no_falling_damage] if data entity @s {OnGround: 1b} run function ut:items/void_totem/tick
