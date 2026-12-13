$execute if block ~ ~ ~ minecraft:piston run setblock ~ ~ ~ minecraft:piston[facing=$(facing),extended=$(extended)] strict
$execute if block ~ ~ ~ minecraft:sticky_piston run setblock ~ ~ ~ minecraft:sticky_piston[facing=$(facing),extended=$(extended)] strict

$execute if score @s ts_piston matches 1 run title @s actionbar [{"text":"Extended = ","color":"white","bold":true},{"text":"$(extended)","color":"white","bold":true}]
$execute if score @s ts_piston matches 2 run title @s actionbar [{"text":"Facing = ","color":"white","bold":true},{"text":"$(facing)","color":"white","bold":true}]

