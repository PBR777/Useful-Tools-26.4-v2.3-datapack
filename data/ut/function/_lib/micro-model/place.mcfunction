data modify entity @s transformation.scale[] set value 1.0f
data modify entity @s transformation.translation[1] set value -0.5
data modify entity @s interpolation_duration set value 2
function ut:_lib/y_axis_rotate
playsound entity.player.levelup block @a ~ ~ ~ 1 1.2
playsound entity.generic.explode block @a ~ ~ ~ 1 1.2
playsound block.glass.place
particle end_rod ~ ~ ~ 0 0 0 0.05 16 force
particle portal ~ ~ ~ 0 0 0 0.6 32 force
