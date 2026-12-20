# This
scoreboard players set @s counter3 0
scoreboard players set @s counter7 0
scoreboard players set @s counter8 0
# Calculate
function ut:_api/cd_tag {cd:1200}
function ut:blocks/xp_creator/api/update_value

# Build Part
execute summon item_display run function ut:_api/build_block_part {id:"xp_creator", part:"orb"}
execute summon item_display run function ut:_api/build_block_part {id:"xp_creator", part:"wave"}

playsound block.metal.place block @a
