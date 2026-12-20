scoreboard players operation @s UUID.0 = @p[tag=User] UUID.0
scoreboard players operation @s UUID.1 = @p[tag=User] UUID.1
scoreboard players operation @s UUID.2 = @p[tag=User] UUID.2
scoreboard players operation @s UUID.3 = @p[tag=User] UUID.3
tag @s add control_wand.victim

execute if entity @s[type=ender_dragon] run return run advancement grant @p[tag=User] only ut:control_ender_dragon
execute if entity @s[type=wither] run advancement grant @p[tag=User] only ut:control_ender_wither