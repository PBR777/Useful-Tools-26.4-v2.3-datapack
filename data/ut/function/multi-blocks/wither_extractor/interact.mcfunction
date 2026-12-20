function ut:multi-blocks/wither_extractor/get_wither_count
execute if score @s counter2 matches 0 run return run title @p[tag=InteractingPlayer] actionbar {text: "未找到凋灵", color: "red"}

function ut:multi-blocks/wither_extractor/ai_action {action: "remove"}
title @p[tag=InteractingPlayer] actionbar [{text: "效率为：", color: "green"}, {text: "0", color: "yellow"}, " 至 (", {text: "floor", color: "yellow"}, "(", {score: {name: "@s", objective: "counter3"}, color: "blue"}, " / ", {text: "8", color: "yellow"}, ") + ", {text: "1", color: "yellow"}," = ", {score: {name: "@s", objective: "counter2"}, color: "blue"}, ")个", {translate: "item.minecraft.nether_star"}, "每分钟"]
execute if score @s counter2 matches 5 run advancement grant @p[tag=InteractingPlayer] only ut:max_efficiency_of_w_e
