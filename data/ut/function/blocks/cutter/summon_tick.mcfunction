execute align xyz if entity @n[tag=cutter.entity,type=marker,dx=0] run return run kill
execute unless block ~ ~ ~ #ut:cuttable run return run kill
tag @s add cutter.entity
