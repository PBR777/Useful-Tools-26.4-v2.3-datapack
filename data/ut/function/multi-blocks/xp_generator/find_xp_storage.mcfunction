execute on passengers run kill @s[tag=multi-block.main.part]
tag @s add multi-block.build

execute summon item_display run function ut:multi-blocks/_api/build_multi-block_part {id:"xp_generator",part:"monitor"}
execute if function ut:multi-blocks/xp_generator/_api/is_xp_storage_nearby run return run function ut:multi-blocks/xp_generator/build
execute summon item_display run function ut:multi-blocks/_api/build_multi-block_part {id:"xp_generator",part:"no_found"}
execute summon text_display run function ut:multi-blocks/_api/build_multi-block_part {id:"xp_generator",part:"no_found_text"}
tag @s remove tick
tag @s remove multi-block.build
