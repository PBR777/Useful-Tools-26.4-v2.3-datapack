function ut:items/ruler/raycast
scoreboard players set @s counter 3
scoreboard players operation @s counter3 /= @s counter

execute if score @s counter3 matches 0.. run title @p[tag=User] actionbar [{"score":{"name":"@s","objective":"counter3"},"color":"green"},"格"]
execute if score @s counter3 matches 0.. run playsound entity.experience_orb.pickup player @p[tag=User]
execute if score @s counter3 matches -1 run title @p[tag=User] actionbar [{"text":"太远了！","color":"red"},">128格"]

kill
