tag @e[type=!#ut:isnt_mob,distance=..5] add Victim
execute positioned ^ ^ ^1 unless function ut:_lib/is_storage at @s as @e[tag=Victim] run loot spawn ^ ^ ^1 kill @s
execute positioned ^ ^ ^1 if function ut:_lib/is_storage at @s as @e[tag=Victim] run loot insert ^ ^ ^1 kill @s
execute as @e[tag=Victim] run damage @s 0
tag @e[tag=Victim] remove Victim

particle end_rod ~ ~ ~ 0 0 0 0.1 64
playsound block.beacon.activate block @a