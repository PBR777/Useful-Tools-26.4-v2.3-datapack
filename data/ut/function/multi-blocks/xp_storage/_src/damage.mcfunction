execute on passengers run kill @s[tag=multi-block.xp_storage.main.part,type=#ut:block_part]
$execute as @e[tag=block.main,type=item_display,distance=..$(power),limit=$(count),sort=random] at @s run function ut:multi-blocks/xp_storage/_src/destroy
execute positioned ~7.5 ~7.5 ~7.5 run function ut:multi-blocks/xp_storage/_src/explode
$particle smoke ~7.5 ~7.5 ~7.5 0 0 0 1 $(particle) force
