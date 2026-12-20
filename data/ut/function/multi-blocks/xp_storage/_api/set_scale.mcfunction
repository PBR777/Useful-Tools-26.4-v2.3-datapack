$data modify entity @s transformation.scale[] set value $(scale)f
scoreboard players operation @s counter2 = @n[tag=multi-block.xp_storage.main,type=item_display,distance=..0.5] counter2
data modify entity @s start_interpolation set value 0
