scoreboard players set @s counter 0
scoreboard players set @s counter2 0
scoreboard players set @s counter3 0
scoreboard players set @s counter4 0
scoreboard players set @s counter5 0
scoreboard players set @s counter6 0
scoreboard players set @s counter7 0
scoreboard players set @s counter8 0
scoreboard players set @s counter9 0

particle end_rod ~ ~0.5 ~ 0 0.3 0 0 8 force

function ut:items/ore_finder/find_raycast

# Output
  execute if entity @s[tag=lvl1] run title @p[tag=User] actionbar ["",{"text":"煤矿: ","color":"black"},{"score":{"name": "@s","objective": "counter"}}]
  execute if entity @s[tag=lvl2] run title @p[tag=User] actionbar ["",{"text":"煤矿: ","color":"black"},{"score":{"name": "@s","objective": "counter"}},", ",{"text":"铜矿: ","color":"#dc7217"},{"score":{"name": "@s","objective": "counter2"}},", 铁矿: ",{"score":{"name": "@s","objective": "counter3"}},", ",{"text":"青金石: ","color":"blue"},{"score":{"name": "@s","objective": "counter4"}}]
  execute if entity @s[tag=lvl3] run title @p[tag=User] actionbar ["",{"text":"煤矿: ","color":"black"},{"score":{"name": "@s","objective": "counter"}},", ",{"text":"铜矿: ","color":"#dc7217"},{"score":{"name": "@s","objective": "counter2"}},", 铁矿: ",{"score":{"name": "@s","objective": "counter3"}},", ",{"text":"青金石: ","color":"blue"},{"score":{"name": "@s","objective": "counter4"}},". ",{"text":"金矿: ","color":"gold"},{"score":{"name": "@s","objective": "counter5"}},", ",{"text":"红石: ","color":"red"},{"score":{"name": "@s","objective": "counter6"}},", ",{"text":"钻石: ","color":"aqua"},{"score":{"name": "@s","objective": "counter7"}},", ",{"text":"绿宝石: ","color":"green"},{"score":{"name": "@s","objective": "counter8"}}]
  execute if entity @s[tag=lvl4] run title @p[tag=User] actionbar ["",{"text":"煤矿: ","color":"black"},{"score":{"name": "@s","objective": "counter"}},", ",{"text":"铜矿: ","color":"#dc7217"},{"score":{"name": "@s","objective": "counter2"}},", 铁矿: ",{"score":{"name": "@s","objective": "counter3"}},", ",{"text":"青金石: ","color":"blue"},{"score":{"name": "@s","objective": "counter4"}},". ",{"text":"金矿: ","color":"gold"},{"score":{"name": "@s","objective": "counter5"}},", ",{"text":"红石: ","color":"red"},{"score":{"name": "@s","objective": "counter6"}},", ",{"text":"钻石: ","color":"aqua"},{"score":{"name": "@s","objective": "counter7"}},", ",{"text":"绿宝石: ","color":"green"},{"score":{"name": "@s","objective": "counter8"}},", ",{"text":"远古遗骸: ","color":"dark_gray"},{"score":{"name": "@s","objective": "counter9"}}]
#