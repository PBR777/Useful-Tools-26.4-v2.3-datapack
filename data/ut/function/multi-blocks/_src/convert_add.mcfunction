execute if entity @n[type=item_display,dx=0,tag=block.main] run return run \
data modify storage ut:temp selectedArea.blocks prepend from entity @n[type=item_display,dx=0,tag=block.main] item.components."minecraft:custom_data".id
data modify storage ut:temp selectedArea.blocks prepend value ""
