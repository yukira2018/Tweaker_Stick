
$execute if score @s ts_icicle matches 1 run title @s actionbar [{"text":"Thickness = ","color":"white","bold":true},{"text":"$(thickness)","color":"white","bold":true}]
$execute if score @s ts_icicle matches 2 run title @s actionbar [{"text":"Vertical Direction = ","color":"white","bold":true},{"text":"$(vertical_direction)","color":"white","bold":true}]
$execute if score @s ts_icicle matches 3 run title @s actionbar [{"text":"Attached = ","color":"white","bold":true},{"text":"$(attached)","color":"white","bold":true}]



$setblock ~ ~ ~ minecraft:icicle[thickness=$(thickness),vertical_direction=$(vertical_direction),attached=$(attached),waterlogged=$(waterlogged)] strict
