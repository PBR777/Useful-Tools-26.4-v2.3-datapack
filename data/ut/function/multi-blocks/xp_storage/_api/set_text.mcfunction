execute if entity @s[tag=multi-block.xp_storage.num.1] run return run data modify entity @s text set value ["", {score: {name: "@n[tag=multi-block.xp_storage.main,type=item_display,distance=..0.5]", objective: "counter"},color:"blue"}," / ",{text: "2147483647", color: "green"}]
execute if entity @s[tag=multi-block.xp_storage.num.2] run return run data modify entity @s text set value ["", {score: {name: "@n[tag=multi-block.xp_storage.main,type=item_display,distance=..0.5]", objective: "counter2"},color:"red"}," / ",{text: "2147483647", color: "green"}]

execute store result storage ut:temp b.value long 2147483648.0 run scoreboard players get @n[tag=multi-block.xp_storage.main,type=item_display,distance=..0.5] counter2
data modify entity @s text set value ["Total: ", {nbt: "b.value", storage: "ut:temp", color: "red"}, " + ", {score: {name: "@n[tag=multi-block.xp_storage.main,type=item_display,distance=..0.5]", objective: "counter"}, color: "blue"}]
