# 随机UUID
execute store result storage ut:return uuid.uuid0 int 1.0 run random value 1..2147483647 ut:multi-block_uuid
execute store result storage ut:return uuid.uuid1 int 1.0 run random value 1..2147483647 ut:multi-block_uuid
execute store result storage ut:return uuid.uuid2 int 1.0 run random value 1..2147483647 ut:multi-block_uuid
execute store result storage ut:return uuid.uuid3 int 1.0 run random value 1..2147483647 ut:multi-block_uuid

execute as @e[tag=multi-block.detect_part,type=item_display,distance=..84] at @s run function ut:multi-blocks/_src/set_tag_uuid with storage ut:temp multi-block

