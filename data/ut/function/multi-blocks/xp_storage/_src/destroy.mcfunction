function ut:blocks/run_destroy_function with entity @s item.components."minecraft:custom_data"
execute on passengers run kill @s[type=#ut:block_part,tag=block.part]
setblock ~ ~ ~ air
kill
