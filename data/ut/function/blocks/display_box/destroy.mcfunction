execute on passengers if entity @s[tag=display_box.item,tag=!display_box.no_item] run function ut:blocks/display_box/drop_item

playsound block.glass.break block @a ~ ~ ~ 1 0.8
particle block{block_state:"glass"} ~ ~ ~ 0.3 0.3 0.3 0 64
return 1
