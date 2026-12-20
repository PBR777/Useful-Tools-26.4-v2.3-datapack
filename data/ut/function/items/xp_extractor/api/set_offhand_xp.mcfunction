execute unless predicate ut:handheld/offhand/xp_extractor run return fail
execute if predicate ut:handheld/offhand/xp_extractor_full run return fail

$scoreboard players set @s counter7 $(value)
$item modify entity @s weapon.offhand [{function: "set_custom_data", tag: {value: $(value)}}, {function: "set_lore", entity: "this", lore: [[{text: "含有经验：", color: "green", italic: false}, {text: "$(value)", color: "blue"}]], mode: "replace_all"}]
item modify entity @s weapon.offhand ut:set_xp_extractor_model
function ut:items/xp_extractor/detect_advancement
