$setblock ~ ~ ~ minecraft:pale_moss_carpet[bottom=$(bottom),east=$(east),north=$(north),south=$(south),west=$(west)] strict

$execute if score @s ts_pale_moss_carpet matches 1 run title @s actionbar [{"text":"Bottom = ","color":"white","bold":true},{"text":"$(bottom)","color":"white","bold":true}]
$execute if score @s ts_pale_moss_carpet matches 2 run title @s actionbar [{"text":"East = ","color":"white","bold":true},{"text":"$(east)","color":"white","bold":true}]
$execute if score @s ts_pale_moss_carpet matches 3 run title @s actionbar [{"text":"North = ","color":"white","bold":true},{"text":"$(north)","color":"white","bold":true}]
$execute if score @s ts_pale_moss_carpet matches 4 run title @s actionbar [{"text":"South = ","color":"white","bold":true},{"text":"$(south)","color":"white","bold":true}]
$execute if score @s ts_pale_moss_carpet matches 5 run title @s actionbar [{"text":"West = ","color":"white","bold":true},{"text":"$(west)","color":"white","bold":true}]
