
$execute if score @s ts_stairs matches 1 run title @s actionbar [{"text":"Facing = ","color":"white","bold":true},{"text":"$(facing)","color":"white","bold":true}]
$execute if score @s ts_stairs matches 2 run title @s actionbar [{"text":"Shape = ","color":"white","bold":true},{"text":"$(shape)","color":"white","bold":true}]
$execute if score @s ts_stairs matches 3 run title @s actionbar [{"text":"Half = ","color":"white","bold":true},{"text":"$(half)","color":"white","bold":true}]

$setblock ~ ~ ~ $(id)[facing=$(facing),half=$(half),shape=$(shape),waterlogged=$(waterlogged)] strict
