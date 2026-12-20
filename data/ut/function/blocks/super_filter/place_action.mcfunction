data modify entity @s item.id set value "ghast_spawn_egg"
data modify entity @s item.components."minecraft:custom_data".id set value "super_filter"
data modify entity @s item.components."minecraft:custom_model_data".strings set value ["ut:super_filter"]
data modify entity @s CustomName set value "super_filter"
data modify entity @s Tags set value ["block.no_hitbox", "block.need_hopper", "ut.block", "super_filter", "super_filter.main"]
function ut:_api/cd_tag {cd: 1}
