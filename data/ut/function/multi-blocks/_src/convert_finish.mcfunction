tellraw @s {text: "多方块结构转化完毕！", color: "green"}
$tellraw @s [{text: "点击", color: "green"}, {text: "此处", color: "blue", click_event: {action: "copy_to_clipboard", value: '$(selectedArea)'}}, "复制结构数据"]

execute at 2373ab6b-6c85-4db9-8ddd-58a7a227273d if block ~ ~ ~ structure_block run setblock ~ ~ ~ air destroy
kill 05acbcba-ffff-3457-05c0-f32e0f315e49
kill 2373ab6b-6c85-4db9-8ddd-58a7a227273d
