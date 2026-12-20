execute as @e[tag=control_wand.victim] at @s if loaded ~ ~ ~ \
  if score @s UUID.0 = @p[tag=User] UUID.0 \
  if score @s UUID.1 = @p[tag=User] UUID.1 \
  if score @s UUID.2 = @p[tag=User] UUID.2 \
  if score @s UUID.3 = @p[tag=User] UUID.3 \
  run tag @s remove control_wand.victim

tag @s remove using.control_wand