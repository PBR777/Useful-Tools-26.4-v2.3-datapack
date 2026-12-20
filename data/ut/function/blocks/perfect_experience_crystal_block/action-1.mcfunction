scoreboard players remove @s counter5 1
execute if score @s counter5 matches ..0 run return run scoreboard players set @s counter4 2
execute align xyz if entity @n[dx=0,type=!#ut:cannot_blocked_placing] run scoreboard players set @s counter4 1