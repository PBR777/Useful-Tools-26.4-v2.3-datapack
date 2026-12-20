execute if entity @s[tag=multi-block.xp_generator.process_bar_blue] \
  run return run function ut:multi-blocks/xp_storage/_api/set_process_bar with storage ut:temp bar

execute if entity @s[tag=multi-block.xp_generator.f_text] \
  run return run data modify entity @s text set value ["", {nbt: "bar.text", storage: "ut:temp", color: "blue"}, " / ", {text: "2147483647", color: "green"}]

execute if entity @s[tag=multi-block.xp_generator.data-0] \
  run data modify entity @s text set value ["TmpF: ", {nbt: "bar.tmpF", storage: "ut:temp", color: "blue"}, ", TmpT: ", {nbt: "bar.tmpT", storage: "ut:temp", color: "red"}]
  