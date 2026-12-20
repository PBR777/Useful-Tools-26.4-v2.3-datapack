# This
tag @s remove filter.main
tag @s remove ut.block

data modify entity @s item.components."minecraft:custom_model_data".strings set value ["ut:filter/block"]
execute align xyz if entity @n[tag=filter.main,type=item_display,dx=0] run return run function ut:blocks/filter/return
execute align xyz if entity @n[tag=super_filter.main,type=item_display,dx=0] run return run function ut:blocks/filter/return

tag @s add filter.main
tag @s add block.no_hitbox
execute align xyz if entity @n[tag=super_hopper.main,type=item_display,dx=0] run return run function ut:blocks/super_filter/place
tag @s add block.need_hopper
function ut:_api/cd_tag {cd:8}

playsound entity.item_frame.place block @a
