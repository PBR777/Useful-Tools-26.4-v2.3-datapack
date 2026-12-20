execute store result score $result value run data get storage ut:temp multi-block.block
execute if score $result value matches 0 run return 1

$execute unless entity @n[type=item_display,dx=0,tag=$(block).main,tag=!multi-block.part] run return fail
$tag @n[type=item_display,dx=0,tag=$(block).main,tag=!multi-block.part] add multi-block.detect_part

return 2
