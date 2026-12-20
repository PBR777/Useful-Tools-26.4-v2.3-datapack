execute summon item_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_storage", part: "xp_singularity"}
execute summon item_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_storage", part: "xp_wave"}
execute summon item_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_storage", part: "process_bar_white"}
execute summon item_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_storage", part: "process_bar_blue"}
execute summon item_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_storage", part: "process_bar_red"}

execute summon item_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_storage", part: "monitor"}
execute summon text_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_storage", part: "xp_value1"}
execute summon text_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_storage", part: "xp_value2"}
execute summon text_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_storage", part: "xp_value_total"}
execute summon text_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_storage", part: "title"}
execute summon text_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_storage", part: "data-0"}
execute summon text_display run function ut:multi-blocks/_api/build_multi-block_part {id: "xp_storage", part: "state_text"}

execute on passengers run data modify entity @s[tag=!multi-block.xp_storage.center] view_range set value 0.55f

execute as @e[type=item_display,distance=..48,tag=multi-block.xp_generator.main] at @s run function ut:multi-blocks/xp_generator/find_xp_storage
function ut:multi-blocks/xp_storage/_api/update_monitor
function ut:multi-blocks/_api/cd_tag {cd: 8}
execute as @p[tag=InteractingPlayer] run advancement grant @s[advancements={ut:xp_value/full=true}] only ut:xp_generation/root
