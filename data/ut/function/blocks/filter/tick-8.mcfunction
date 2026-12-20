execute store result score @s counter9 run data get block ~ ~1 ~ Items[0].count
execute if score @s counter9 matches 1 run data modify block ~ ~ ~ TransferCooldown set value 9