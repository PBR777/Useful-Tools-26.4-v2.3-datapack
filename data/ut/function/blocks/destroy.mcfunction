execute if entity @s[tag=block.protecting] run return run function ut:blocks/_src/tell_protecting
execute if entity @s[tag=block.unbreakable] run return fail

$execute unless function ut:blocks/$(id)/destroy run return fail
execute if entity @s[tag=multi-block.part] run function ut:multi-blocks/_api/break_down with entity @s item.components."minecraft:custom_data"."multi-block"
$execute if entity @s[tag=!block.no_drop] as @p[tag=Miner] if entity @s[gamemode=!creative] run loot spawn ~ ~ ~ loot ut:blocks/$(id)
execute on passengers run kill @s[tag=block.part]
kill
return 1
