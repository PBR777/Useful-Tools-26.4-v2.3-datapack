# @Param sizeX, sizeY, sizeZ
# @Param dx, dy, dz
#

#
# 自定义多方块结构是正面必须朝向南方！
#

execute if entity 05acbcba-ffff-3457-05c0-f32e0f315e49 run return run function ut:multi-blocks/_src/select_fail

# 显示边框
$execute positioned ~$(dx) ~$(dy) ~$(dz) run setblock ~-1 ~-1 ~-1 structure_block{showboundingbox:true,sizeX:$(sizeX),sizeY:$(sizeY),sizeZ:$(sizeZ),mode:"SAVE",name:"ut:useless/bounding-box",posX:1,posY:1,posZ:1}

# 05acbcba-ffff-3457-05c0-f32e0f315e49
$execute align xyz run summon marker ~$(dx) ~$(dy) ~$(dz) {UUID:[I;95206586,-52137,96531246,254893641]}
# 2373ab6b-6c85-4db9-8ddd-58a7a227273d
$execute align xyz positioned ~$(dx) ~$(dy) ~$(dz) run summon marker ~-1 ~-1 ~-1 {UUID:[I;594783083,1820675513,-1914873689,-1574492355]}

$data modify storage ut:temp selectedArea set value {id:"__MULTI_BLOCK_ID__",sizeX:$(sizeX),sizeY:$(sizeY),sizeZ:$(sizeZ),dx:$(dx),dy:$(dy),dz:$(dz),blocks:[]}

$tellraw @s [{text: "成功创建选区：", color: "green"}, {text: "{sizeX: $(sizeX), sizeY: $(sizeY), sizeZ: $(sizeZ)}", color: "blue"}]
tellraw @s [{text: "用", color: "green"}, {text: "这条指令", color: "blue", click_event: {action: "suggest_command", command: "/function ut:multi-blocks/_api/develop/convert"}}, "导出多方块结构数据"]
return 1
