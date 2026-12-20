# Function
  execute as @e[tag=tick.1,tag=tick,type=item_display] at @s if loaded ~ ~ ~ run function ut:tick_head
  execute as @e[type=arrow,tag=op_arrow] at @s run function ut:items/op_things/crossbow/arrow_tick

# Using item
  execute as @a[scores={uw=1..}] at @s run function ut:items/use_item with entity @s SelectedItem.components."minecraft:custom_data"

# Using op_things
  execute as @a[tag=using.control_wand] at @s run function ut:items/op_things/control_wand/tick

# Reset
  scoreboard players reset @a uw
  scoreboard players remove @a using_cd 1
