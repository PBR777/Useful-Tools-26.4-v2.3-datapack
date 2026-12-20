tag @s remove spike.main
execute positioned ~-0.5 ~-0.5 ~-0.5 if entity @n[tag=spike.main,dx=0,type=item_display] run return run function ut:blocks/spike/return

# This
data modify entity @s[tag=!spike.diamond] item.components."minecraft:custom_model_data".strings set value ["ut:spike/normal"]
data modify entity @s[tag=spike.diamond] item.components."minecraft:custom_model_data".strings set value ["ut:spike/diamond"]
tag @s[tag=!spike.diamond] add spike.normal
tag @s add spike.main
tag @s add block.no_hitbox
tag @s add block.need_block_below
function ut:_api/cd_tag {cd:8}

playsound block.stone.place block @a