particle small_flame ~ ~ ~ 0 0 0 0.2 4 force
$particle warped_spore ~ ~ ~ 2 2 2 0 $(count) force
$execute as @e[distance=..7.4] run damage @s $(count) lightning_bolt at ~ ~ ~
