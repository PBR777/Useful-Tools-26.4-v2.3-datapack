execute as @e[distance=..5,type=!#ut:isnt_mob,nbt={Age:0}] run data modify entity @s InLove set value 590
playsound block.dispenser.dispense block @a
particle dust{scale:1.0,color:[1,0,0]} ~ ~ ~ 1 1 1 0 64