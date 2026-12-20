function ut:multi-blocks/xp_generator/_api/update_monitor
title @p[tag=InteractingPlayer] actionbar {"text":"已更新监视信息！","color":"green"}

execute if score @s counter2 matches 2147483647 if score @s counter4 matches 2147483647 \
        run advancement grant @p[tag=InteractingPlayer] only ut:xp_generation/full_rate_xp_generator
