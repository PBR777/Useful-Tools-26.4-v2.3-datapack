item modify entity @s weapon.offhand {"type":"set_components","components":{"!repair_cost":{}}}
item replace entity @s[gamemode=!creative] weapon.mainhand with air
playsound block.anvil.use player @a
playsound entity.item.break player @a
xp add @s[gamemode=!creative] -112
