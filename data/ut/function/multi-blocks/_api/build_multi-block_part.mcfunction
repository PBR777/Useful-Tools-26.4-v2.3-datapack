$tag @s add multi-block.$(id)
$tag @s add multi-block.$(id).main.part
$tag @s add multi-block.$(id).$(part)
tag @s add multi-block.main.part

data modify entity @s item.id set value "ghast_spawn_egg"
$data modify entity @s item.components."minecraft:custom_data"."multi-block".id set value "$(id)"

execute align xyz rotated as @n[type=item_display,dx=0,tag=multi-block.build] run tp @s ~ ~ ~ ~ ~
execute align xyz run ride @s mount @n[type=item_display,dx=0,tag=multi-block.build]

$function ut:multi-blocks/$(id)/_build/$(part) {id:"$(id)",part:"$(part)"}
