execute if block ~ ~ ~ barrier[waterlogged=false] run return run function ut:blocks/fishing_block/detect_water_fail
title @p[tag=InteractingPlayer] actionbar {color: "green", text: "正在捕鱼..."}
playsound entity.experience_orb.pickup block @p[tag=InteractingPlayer]
