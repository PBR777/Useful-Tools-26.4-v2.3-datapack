# counter3 -> Count of Xp Multiplier
# counter7 -> Base Experience
# counter8 -> Base Experience / 100
# counter9 -> Final Experience

execute unless entity @n[tag=xp_collector.main,type=item_display,distance=..8] run return run title @p[tag=InteractingPlayer] actionbar {"text": "没有在8格内找到经验收集器", "color": "red"}
title @p[tag=InteractingPlayer] actionbar [{"text":"含有","color":"green"},{"score":{"name":"@s","objective":"counter7"},"color":"blue"},"点经验，单次生成",{"score":{"name":"@s","objective":"counter8"},"color":"blue"},"(",{"text":"floor","color":"yellow"},"(",{"score":{"name":"@s","objective":"counter3"},"color":"blue"}," x ",{"text":"0.8","color":"yellow"},") + ",{"text":"1","color":"yellow"},") = ",{"score":{"name":"@s","objective":"counter9"},"color":"blue"},"点经验"]
