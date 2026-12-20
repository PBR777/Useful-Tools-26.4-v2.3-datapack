execute store result score @s counter3 if entity @e[tag=xp_creator.main,distance=..8,type=item_display]
execute at @e[tag=xp_creator.main,distance=..8,type=item_display] run function ut:_lib/particle_to_block with entity @s item.components."minecraft:custom_data"

execute if score @s counter3 matches 0 run return run title @p[tag=InteractingPlayer] actionbar {"text": "没有在8格内找到任何经验制造机", "color": "red"}
title @p[tag=InteractingPlayer] actionbar [{"text": "已为", "color": "green"}, {"score": {"name": "@s", "objective": "counter3"}, "color": "blue"}, "台", {"text": "经验制造机", "color": "blue"}, "提供基础经验值的", {"text": "0.8", "color": "blue"}, "倍率加成"]
execute if score @s counter3 matches 16.. run advancement grant @p[tag=InteractingPlayer] only ut:connect_1_multiplier_to_16_creaters
