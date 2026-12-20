# Build Part
execute summon item_display run function ut:_api/build_block_part {id: "display_box", part:"wool"}
execute summon item_display run function ut:_api/build_block_part {id: "display_box", part:"item"}

# This
item replace entity @s container.0 with glass

playsound block.glass.place block @a ~ ~ ~ 1 1.5

function ut:_api/cd_tag {cd: 50}
