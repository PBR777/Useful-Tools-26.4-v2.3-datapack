tag @s add DirectAttacker
execute on origin run tag @s add Attacker
execute as @e[distance=..7,type=!#ut:isnt_mob,tag=!Attacker] run function ut:items/op_things/crossbow/entity_damage
execute on origin run tag @s remove Attacker

playsound entity.generic.explode neutral @a
particle explosion ~ ~ ~ 2 2 2 0 10 force
