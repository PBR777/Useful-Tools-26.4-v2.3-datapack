execute align xyz summon item_display run function ut:items/portal/set_pos

particle dust{scale:1.0,color:[0.0,0.286,0.263]} ~ ~1 ~ 0.5 0.5 0.5 0 32
particle end_rod ~ ~ ~ 0 0 0 0.2 32 force
playsound entity.experience_orb.pickup neutral @a

advancement grant @s only ut:store_pos
execute if predicate ut:under_zero run advancement grant @s only ut:store_pos_in_void
