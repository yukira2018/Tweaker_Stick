
$execute if score @s ts_crafter matches 1 run title @s actionbar [{"text":"Orientation = ","color":"white","bold":true},{"text":"$(orientation)","color":"white","bold":true}]
$execute if score @s ts_crafter matches 2 run title @s actionbar [{"text":"Crafting = ","color":"white","bold":true},{"text":"$(crafting)","color":"white","bold":true}]


$setblock ~ ~ ~ minecraft:crafter[orientation=$(orientation),crafting=$(crafting)] strict

