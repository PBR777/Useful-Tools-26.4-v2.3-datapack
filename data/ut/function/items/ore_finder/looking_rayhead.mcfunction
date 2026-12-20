execute store result score @s counter2 run attribute @p[tag=User] block_interaction_range get 3
execute run function ut:items/ore_finder/looking_raycast
execute at @s align xyz positioned ~0.5 ~0.5 ~0.5 run function ut:items/ore_finder/find_rayhead
kill
