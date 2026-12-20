execute store result score @s counter2 positioned ~-1 ~-4 ~-1 align xyz if entity @e[dx=2,dy=3,dz=2,type=wither]
execute if score @s counter2 matches 33.. run scoreboard players set @s counter2 32
scoreboard players operation @s counter3 = @s counter2
scoreboard players set @s counter5 8
scoreboard players operation @s counter2 /= @s counter5
return run scoreboard players add @s counter2 1