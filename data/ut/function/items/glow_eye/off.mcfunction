item modify entity @s weapon.mainhand {"type":"set_components","components":{"!enchantment_glint_override":{}}}
tag @s remove opening_glow_eye
effect clear @e[distance=0.1..128,type=!#ut:isnt_mob] glowing

playsound minecraft:block.beacon.deactivate player @a