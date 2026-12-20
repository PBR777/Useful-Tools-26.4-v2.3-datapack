execute store result score @s counter run attribute @s max_health modifier value get ut:heart
execute if score @s counter matches ..39 run return run function ut:items/heart/add_health
title @s actionbar {"text": "已达到上限！", "color": "red"}
advancement grant @s only ut:full_health
