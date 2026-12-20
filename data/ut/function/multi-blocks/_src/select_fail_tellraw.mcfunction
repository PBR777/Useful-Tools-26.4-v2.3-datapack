$tellraw @s [{text: "已近选择了一个多方块结构: ", color: "yellow"}, \
  {extra: [{text: "($(x), $(y), $(z))", color: "blue"}, ], text: "", click_event: {action: "suggest_command", command: "/tp $(x) $(y) $(z)"}}]
tellraw @s [{text: "用", color: "yellow"}, {text: "这条指令", color: "blue", click_event: {action: "suggest_command", command: "/function ut:multi-blocks/_api/develop/convert"}}, "结束上一个选择区域"]
data remove storage ut:temp pos.full
