# Constant
function ut:multi-blocks/_api/build_monitor_text {y: 1.03f}

data modify entity @s text set value ["", {nbt: "bar.text", storage: "ut:temp", color: "red"}, " / ", {text: "2147483647", color: "green"}]
