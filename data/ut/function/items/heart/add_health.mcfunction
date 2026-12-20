execute store result storage ut:temp health.value double 1.0 run scoreboard players add @s counter 2

attribute @s max_health modifier remove ut:heart
function ut:items/heart/add with storage ut:temp health

execute store result score @s counter2 run attribute @s max_health get
title @s actionbar [{text: "当前最大血量：", color: "green"}, {score: {name: "@s", objective: "counter2"}}, "！"]
execute if score @s counter matches 40.. run advancement grant @s only ut:full_health

particle dust{scale: 1.0, color:[1.0, 0.0, 0.0]} ~ ~1 ~ 0.8 0.8 0.8 0 32 force
playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 0 0
function ut:_lib/change_item_count {count: -1}
