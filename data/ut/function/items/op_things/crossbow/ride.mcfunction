execute on origin on vehicle if entity @s[tag=op_arrow] run kill

data merge entity @s {NoGravity:1b,damage:0.0d,PierceLevel:0b}
scoreboard players set @s counter5 160
data remove entity @s weapon
tag @s add op_arrow
tag @s add no_damage

ride @p[tag=User] mount @s
