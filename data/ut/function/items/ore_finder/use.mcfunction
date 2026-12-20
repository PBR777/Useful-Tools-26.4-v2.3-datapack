execute store result score @s counter9 run data get entity @s SelectedItem.components."minecraft:custom_data".lvl

execute if score @s counter9 matches 1 run summon item_display ~ ~ ~ {Tags:["lvl1","ore_finder","lvl-1"]}
execute if score @s counter9 matches 2 run summon item_display ~ ~ ~ {Tags:["lvl2","ore_finder","lvl-1","lvl-2"]}
execute if score @s counter9 matches 3 run summon item_display ~ ~ ~ {Tags:["lvl3","ore_finder","lvl-1","lvl-2","lvl-3"]}
execute if score @s counter9 matches 4 run summon item_display ~ ~ ~ {Tags:["lvl4","ore_finder","lvl-1","lvl-2","lvl-3","lvl-4"]}

execute anchored eyes positioned ^ ^ ^ as @n[tag=ore_finder,type=item_display] run tp @s ~ ~ ~ ~ ~
execute as @n[tag=ore_finder,type=item_display] at @s run function ut:items/ore_finder/looking_rayhead
