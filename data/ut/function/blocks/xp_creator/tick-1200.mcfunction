# Calculate when Place, Input Experience, Place Xp Multiplier, Destroy Xp Multiplier.

function ut:blocks/xp_creator/api/update_value
function ut:_api/particle_to_block with entity @n[tag=xp_collector.main,type=item_display,distance=..8] item.components."minecraft:custom_data"
playsound block.beacon.activate block @a
particle dust{color:[0.0,1.0,0.0],scale:1.0} ~ ~ ~ 0.8 0.8 0.8 0 32 force
