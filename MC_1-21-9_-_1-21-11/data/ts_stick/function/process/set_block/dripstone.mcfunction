$setblock ~ ~ ~ minecraft:pointed_dripstone[thickness=$(thickness),vertical_direction=$(vertical_direction),waterlogged=$(waterlogged)] strict

$execute if score @s ts_dripstone matches 1 run title @s actionbar [{"text":"Thickness = ","color":"white","bold":true},{"text":"$(thickness)","color":"white","bold":true}]
$execute if score @s ts_dripstone matches 2 run title @s actionbar [{"text":"Vertical Direction = ","color":"white","bold":true},{"text":"$(vertical_direction)","color":"white","bold":true}]

