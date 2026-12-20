title @p[tag=InteractingPlayer] actionbar [         \
  {text: "无法检测多方块结构：", color: "red"},     \
  {nbt: "pos.multi-block_id", storage: "ut:temp"},  \
  "，位于", [{text:"(", color: "blue"},           \
  {nbt: "pos.x", storage: "ut:temp"}, ", ",         \
  {nbt: "pos.y", storage: "ut:temp"}, ", ",         \
  {nbt: "pos.z", storage: "ut:temp"}, ")"],         \
  "的方块应为",                                      \
  {nbt: "pos.id", storage:"ut:temp"}                \
]