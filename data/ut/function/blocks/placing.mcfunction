tag @s add Placer
execute as @n[tag=block.placing,type=marker] at @s align xyz run function ut:blocks/place_head
tag @s remove Placer

advancement revoke @s only ut:_using/block_spawn_egg
