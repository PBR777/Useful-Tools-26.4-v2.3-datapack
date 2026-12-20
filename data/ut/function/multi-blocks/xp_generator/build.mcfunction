# Load efficiency
execute positioned ^ ^ ^-2 positioned ~-1 ~-1 ~-1 align xyz run function ut:multi-blocks/xp_generator/_src/get_e
execute store result storage ut:temp bar.process double 0.0000000004656612875245797 run scoreboard players get @s counter
execute store result storage ut:temp bar.text int 1.0 run scoreboard players get @s counter

execute summon item_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_generator", part: "process_bar_white"}
execute summon item_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_generator", part: "process_bar_red"}
execute summon item_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_generator", part: "process_bar_blue"}

execute summon text_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_generator", part: "title"}
execute summon text_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_generator", part: "efficiency"}
execute summon text_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_generator", part: "fuel"}
execute summon text_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_generator", part: "data-0"}

execute summon text_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_generator", part: "e_text"}
execute summon text_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_generator", part: "f_text"}

tag @s add tick
tag @s remove multi-block.build

function ut:multi-blocks/xp_generator/_api/update_monitor
