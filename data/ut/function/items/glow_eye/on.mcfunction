item modify entity @s weapon.mainhand {"type":"set_components","components":{"enchantment_glint_override":true}}
tag @s add opening_glow_eye
function ut:items/glow_eye/tick

playsound entity.experience_orb.pickup player @a ~ ~ ~ 1 0 0
playsound minecraft:block.beacon.activate player @a