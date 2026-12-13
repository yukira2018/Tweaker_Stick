$execute if block ~ ~ ~ minecraft:blast_furnace run setblock ~ ~ ~ minecraft:blast_furnace[facing=$(facing),lit=$(lit)] strict
$execute if block ~ ~ ~ minecraft:furnace run setblock ~ ~ ~ minecraft:furnace[facing=$(facing),lit=$(lit)] strict
$execute if block ~ ~ ~ minecraft:smoker run setblock ~ ~ ~ minecraft:smoker[facing=$(facing),lit=$(lit)] strict


$execute if score @s ts_furnace matches 1 run title @s actionbar [{"text":"Facing = ","color":"white","bold":true},{"text":"$(facing)","color":"white","bold":true}]
$execute if score @s ts_furnace matches 2 run title @s actionbar [{"text":"Lit = ","color":"white","bold":true},{"text":"$(lit)","color":"white","bold":true}]

