execute positioned ~1 ~ ~ summon marker run function ut:blocks/cutter/summon_tick
execute positioned ~-1 ~ ~ summon marker run function ut:blocks/cutter/summon_tick
execute positioned ~ ~ ~1 summon marker run function ut:blocks/cutter/summon_tick
execute positioned ~ ~ ~-1 summon marker run function ut:blocks/cutter/summon_tick
execute positioned ~ ~1 ~ summon marker run function ut:blocks/cutter/summon_tick
execute positioned ~1 ~1 ~ summon marker run function ut:blocks/cutter/summon_tick
execute positioned ~-1 ~1 ~ summon marker run function ut:blocks/cutter/summon_tick
execute positioned ~ ~1 ~1 summon marker run function ut:blocks/cutter/summon_tick
execute positioned ~ ~1 ~-1 summon marker run function ut:blocks/cutter/summon_tick
execute positioned ~ ~-1 ~ summon marker run function ut:blocks/cutter/summon_tick

execute if block ~ ~ ~ #ut:cuttable run setblock ~ ~ ~ air destroy
execute positioned ~-0.5 ~-0.5 ~-0.5 run tag @e[type=item,dx=0] add log
kill