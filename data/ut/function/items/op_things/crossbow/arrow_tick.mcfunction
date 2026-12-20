execute unless loaded ~ ~ ~ run return run kill
scoreboard players remove @s counter5 1
execute if score @s counter5 matches ..0 run return run kill

execute if data entity @s {inGround:1b} run function ut:items/op_things/crossbow/hit_block
particle end_rod ~ ~ ~ 0 0 0 0 1 force
