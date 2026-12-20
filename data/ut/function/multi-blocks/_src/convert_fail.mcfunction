tellraw @s {text: "看来这个世界还没有选择多方块结构！", color: "green"}
tellraw @s [{text: "用", color: "green"}, {text: "这条指令", color: "blue", click_event: {action: "suggest_command", command: "/function ut:multi-blocks/_api/develop/select {}"}}, "选择一个区域"]

return fail
