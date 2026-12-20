data modify entity @s transformation.translation set value [0.0f,0.0f,-7.0f]
data modify entity @s item.components."minecraft:custom_model_data".strings set value ["ut:xp_wave_big"]
data modify entity @s interpolation_duration set value 200
function ut:multi-blocks/xp_storage/_api/facing_randomly
tag @s add multi-block.xp_storage.center
