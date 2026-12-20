function ut:multi-blocks/wither_extractor/get_wither_count

execute positioned ~ ~1 ~ run function ut:multi-blocks/wither_extractor/loot

playsound block.beacon.activate block @a ~ ~ ~ 3
playsound block.dispenser.dispense block @a ~ ~ ~ 3
particle dust{scale:1.0, color: [0.0, 1.0, 0.0]} ~ ~36 ~ 0 48 0 0 512 force
particle smoke ~ ~0.3 ~ 0 0 0 0.12 24
