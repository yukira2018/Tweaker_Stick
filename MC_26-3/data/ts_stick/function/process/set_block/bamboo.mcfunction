$setblock ~ ~ ~ minecraft:bamboo[age=$(age),leaves=$(leaves)] strict

$execute if score @s ts_bamboo matches 1 run title @s actionbar [{"text":"Leaves = ","color":"white","bold":true},{"text":"$(leaves)","color":"white","bold":true}]
$execute if score @s ts_bamboo matches 2 run title @s actionbar [{"text":"Age = ","color":"white","bold":true},{"text":"$(age)","color":"white","bold":true}]

