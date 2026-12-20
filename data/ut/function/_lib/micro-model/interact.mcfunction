execute store result score @s counter6 run data get entity @s transformation.scale[0]
scoreboard players add @s counter6 1
execute if score @s counter6 matches 6.. run scoreboard players set @s counter6 1
execute store result entity @s transformation.scale[] float 1.0 run scoreboard players get @s counter6
data modify entity @s start_interpolation set value 0
playsound ui.button.click block @a
