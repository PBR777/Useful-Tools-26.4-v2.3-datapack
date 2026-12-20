# this.counter8 -> Total Experience Add Amount of Xp Creater

scoreboard players set @s counter8 0
scoreboard players operation @s counter8 += @e[tag=xp_creator.main,type=item_display,distance=..8] counter9
