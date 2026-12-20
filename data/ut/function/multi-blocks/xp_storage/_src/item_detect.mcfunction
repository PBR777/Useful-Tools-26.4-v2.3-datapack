execute store result score @s counter9 run data get block ~ ~ ~ Items[0].count
$execute unless score @s counter9 matches $(count).. run return fail
data modify storage ut:temp v set from block ~ ~ ~ Items[0]
$execute if data storage ut:temp {v:{id:"$(id)"}} run return run data remove storage ut:temp v
$execute if data storage ut:temp {v:{components:{"minecraft:custom_data":{id:"$(id)"}}}} run return run data remove storage ut:temp v
data remove storage ut:temp v
return fail
