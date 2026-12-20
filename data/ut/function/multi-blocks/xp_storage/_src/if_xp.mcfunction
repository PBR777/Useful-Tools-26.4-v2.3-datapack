execute if data block ~ ~ ~ Items[0].components."minecraft:custom_data".value run return run function ut:multi-blocks/xp_storage/store-2
execute positioned ^ ^-16 ^ if function ut:_api/is_storage positioned ^ ^16 ^ run function ut:multi-blocks/xp_storage/recipes_detect
