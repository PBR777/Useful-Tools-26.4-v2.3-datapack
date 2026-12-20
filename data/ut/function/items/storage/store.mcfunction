# Load
    item replace entity @s weapon.mainhand from entity @p[tag=User] weapon.mainhand
    item replace entity @s armor.head from entity @s weapon.mainhand

    item replace entity @p[tag=User] weapon.mainhand with air

# Store
    data modify storage ut:temp e set value [{}, {}, {}, {}, {}, {}, {}, {}, {}]
    execute as @p[tag=User] run function ut:items/storage/store_hot_bar
    data modify entity @s equipment.mainhand.components."minecraft:custom_data".hotbar_storage set from storage ut:temp e

# Take
    data modify storage ut:temp e set from entity @s equipment.head.components."minecraft:custom_data".hotbar_storage

    data modify entity @s equipment.offhand set from storage ut:temp e[0]
    item replace entity @p[tag=User] container.0 from entity @s weapon.offhand
    data modify entity @s equipment.offhand set from storage ut:temp e[1]
    item replace entity @p[tag=User] container.1 from entity @s weapon.offhand
    data modify entity @s equipment.offhand set from storage ut:temp e[2]
    item replace entity @p[tag=User] container.2 from entity @s weapon.offhand
    data modify entity @s equipment.offhand set from storage ut:temp e[3]
    item replace entity @p[tag=User] container.3 from entity @s weapon.offhand
    data modify entity @s equipment.offhand set from storage ut:temp e[4]
    item replace entity @p[tag=User] container.4 from entity @s weapon.offhand
    data modify entity @s equipment.offhand set from storage ut:temp e[5]
    item replace entity @p[tag=User] container.5 from entity @s weapon.offhand
    data modify entity @s equipment.offhand set from storage ut:temp e[6]
    item replace entity @p[tag=User] container.6 from entity @s weapon.offhand
    data modify entity @s equipment.offhand set from storage ut:temp e[7]
    item replace entity @p[tag=User] container.7 from entity @s weapon.offhand
    data modify entity @s equipment.offhand set from storage ut:temp e[8]
    item replace entity @p[tag=User] container.8 from entity @s weapon.offhand

    data remove storage ut:temp e

execute store success score @s counter if data entity @p[tag=User] SelectedItem
execute if score @s counter matches 1 as @p[tag=User] run function ut:items/storage/return

item replace entity @p weapon.mainhand from entity @s weapon.mainhand
playsound ui.button.click player @p[tag=User]
kill
