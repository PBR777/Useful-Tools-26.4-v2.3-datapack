execute as @n[dx=0,type=!#ut:isnt_mob,tag=!User,tag=!control_wand.victim] at @s run function ut:items/op_things/control_wand/copy_uuid

tag @p[tag=User] add using.control_wand
scoreboard players set @s counter2 2147483647