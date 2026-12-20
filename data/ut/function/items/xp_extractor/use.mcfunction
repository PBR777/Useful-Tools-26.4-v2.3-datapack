damage @s 2 generic
playsound entity.experience_orb.pickup player @a ~ ~ ~ 0.3
execute store result score @s counter7 run data get entity @s SelectedItem.components."minecraft:custom_data".value

execute if predicate ut:sneaking run function ut:items/xp_extractor/get
execute unless predicate ut:sneaking run function ut:items/xp_extractor/store
execute if data entity @s {SelectedItem: {components: {"minecraft:custom_data": {full: true}}}} run return run item modify entity @s weapon.mainhand {type: "set_custom_data", tag: {xp: 2147483647}}

execute if score @s counter7 matches ..-1 run function ut:items/xp_extractor/full
execute store result storage ut:temp c.value int 1.0 run scoreboard players get @s counter7
function ut:items/xp_extractor/set_xp with storage ut:temp c
data remove storage ut:temp c

function ut:items/xp_extractor/detect_advancement
