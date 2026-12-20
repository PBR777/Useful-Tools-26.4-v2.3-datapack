tag @s add User

item modify entity @s[predicate=ut:handheld/mainhand/op_things/crossbow] weapon.mainhand ut:charge
item modify entity @s[predicate=ut:handheld/offhand/op_things/crossbow] weapon.offhand ut:charge

execute unless predicate ut:handheld/offhand/op_things/crossbow as @n[type=arrow,nbt={PierceLevel:-116b},tag=!op_arrow] run function ut:items/op_things/crossbow/tag_add
execute if predicate ut:handheld/offhand/op_things/crossbow as @n[type=arrow,nbt={PierceLevel:-116b},tag=!op_arrow] run function ut:items/op_things/crossbow/ride

tag @s remove User
advancement revoke @s only ut:_using/op_things/crossbow