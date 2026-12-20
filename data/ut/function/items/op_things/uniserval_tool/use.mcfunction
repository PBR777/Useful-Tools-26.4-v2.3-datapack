advancement revoke @s only ut:_using/op_things/universal_tool
tag @s add User
execute if predicate ut:sneaking run function ut:items/wrench/mine/mining
execute if predicate ut:sneaking run return run tag @s remove User
execute if score @s using_cd matches 1.. run return 1
function ut:items/wrench/interact/interacting
scoreboard players set @s using_cd 2
tag @s remove User
