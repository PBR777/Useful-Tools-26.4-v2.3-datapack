data modify entity @s transformation.translation set value [0.0f, 0.0f, -7.0f]
data modify entity @s item.components."minecraft:custom_model_data".strings set value ["ut:xp_storage/singularity"]
data modify entity @s interpolation_duration set value 300
function ut:multi-blocks/_api/cd_tag {cd: 1}
data modify entity @s item.components."minecraft:custom_data"."multi-block".id set value "xp_storage"
tag @s add multi-block.xp_storage.center
tag @s add multi-block.xp_storage.particle
