$tag @s add $(id)
$tag @s add $(id).$(part)
tag @s add block.part
tag @s add ut.block

execute align xyz run ride @s mount @n[type=item_display,dx=0,tag=block.build]

data modify entity @s item.id set value "ghast_spawn_egg"
$data modify entity @s item.components."minecraft:custom_data".id set value "$(id)"
$data modify entity @s item.components."minecraft:custom_model_data".strings set value ["ut:$(id)/$(part)"]

$function ut:blocks/$(id)/build/$(part) {id:"$(id)",part:"$(part)"}
