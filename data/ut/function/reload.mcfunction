##
#    |     |   /-----\   /-----\   /-----\   |     |   |      
#    |     |   |         |         |         |     |   |      
#    |     |   \-----\   +-----    +-----    |     |   |      
#    |     |         |   |         |         |     |   |      
#    \-----/   \-----/   \-----/   |         \-----/   \-----/
#
#    ---+---   /-----\   /-----\   |         /-----\
#       |      |     |   |     |   |         |      
#       |      |     |   |     |   |         \-----\
#       |      |     |   |     |   |               |
#       |      \-----/   \-----/   \-----/   \-----/
#
# 实用工具
# By PBR777
##

# Add scoreboard
  scoreboard objectives add value dummy

  scoreboard objectives add counter dummy
  scoreboard objectives add counter2 dummy
  scoreboard objectives add counter3 dummy
  scoreboard objectives add counter4 dummy
  scoreboard objectives add counter5 dummy
  scoreboard objectives add counter6 dummy
  scoreboard objectives add counter7 dummy
  scoreboard objectives add counter8 dummy
  scoreboard objectives add counter9 dummy
  scoreboard objectives add uw used:warped_fungus_on_a_stick
  scoreboard objectives add using_cd dummy

  # UUID
    scoreboard objectives add UUID.0 dummy
    scoreboard objectives add UUID.1 dummy
    scoreboard objectives add UUID.2 dummy
    scoreboard objectives add UUID.3 dummy
    execute as @a run function ut:_api/get_uuid

  scoreboard players set $const.150 value 150

# Reset Advancement
  execute as @a run function ut:advancement

# Entity
  forceload add 0 0

  kill 78281e90-388b-4e1d-9b8b-0bc98e6d1358
  summon marker 0 0 0 {UUID: [I;2015895184, 948653597, -1685386295, -1905454248]}

# Start cooldown
  schedule function ut:cd/cd8 8
  schedule function ut:cd/cd20 20
  schedule function ut:cd/cd50 50
  schedule function ut:cd/cd1200 1200

execute as @a run attribute @s max_health modifier add ut:heart 0.0 add_value

# Set data
  data modify storage ut:data color set value ["red", "green", "blue", "yellow", "orange", "pink", "lime", "purple", "light_blue", "cyan", "magenta", "brown", "white", "light_gray", "gray", "black"]
  function ut:reload_multi-block_data

tellraw @a {text: "“实用工具”加载成功！"}
