$item modify entity @s weapon.mainhand [{function: "set_custom_data", tag: {value: $(value)}}, {function: "set_lore", entity: "this", lore: [[{text: "含有经验：", color: "green", italic: false}, {text: "$(value)", color: "blue"}]], mode: "replace_all"}]
item modify entity @s weapon.mainhand ut:set_xp_extractor_model
