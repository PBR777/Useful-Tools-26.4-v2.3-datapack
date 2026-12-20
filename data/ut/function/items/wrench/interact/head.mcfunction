function ut:items/wrench/rayhead
kill
execute at @s align xyz if block ~ ~ ~ barrier as @n[type=item_display,tag=block.main,dx=0] at @s run return run function ut:interact_head
