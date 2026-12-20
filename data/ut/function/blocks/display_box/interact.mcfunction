execute on passengers if entity @s[tag=display_box.wool] store result entity @s item.components."minecraft:custom_data".color byte 1.0 run function ut:blocks/display_box/color
advancement grant @p[tag=InteractingPlayer] only ut:change_display_box_color
