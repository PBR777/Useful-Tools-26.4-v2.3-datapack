# 已经是多方块结构了
execute if entity @s[tag=multi-block.part] run return fail

# 优先检测最有可能错误的方块，以减少卡顿
scoreboard players set @s value 1

function ut:multi-blocks/_src/detect_failure_block \
         with entity @s item.components."minecraft:custom_data"."multi-block".failure_block

execute if score @s value matches 0 run return fail

# 侦测多方块结构
$data modify storage ut:temp multi-block set from storage ut:multi-block $(id)

tag @s add multi-block.detect_main
execute summon marker run function ut:multi-blocks/_src/if_multi-block with storage ut:temp multi-block
tag @s remove multi-block.detect_main

# 检测无效
execute if score $i value matches 0 run return fail

# 检测成功
# 追加标签
tag @s add multi-block.detect_part
function ut:multi-blocks/_src/tag_uuid

$tag @s add multi-block.$(id).main
tag @s add multi-block.main

tag @s add multi-block.build
$function ut:multi-blocks/$(id)/build_successfully
tag @s remove multi-block.build

# 绑定建造玩家
data modify entity @s item.components."minecraft:custom_data"."multi-block".build_player set from entity @p[tag=InteractingPlayer] UUID

data remove entity @s item.components."minecraft:custom_data"."multi-block".failure_block

playsound entity.player.levelup block @a ~ ~ ~ 1.5
playsound entity.generic.explode block @a ~ ~ ~ 1.5
particle end_rod ~ ~ ~ 0 0 0 0.15 128 force
particle portal ~ ~ ~ 0 0 0 2 256 force
