
$execute if score @s ts_walls matches 1 run title @s actionbar [{"text":"West = ","color":"white","bold":true},{"text":"$(west)","color":"white","bold":true}]
$execute if score @s ts_walls matches 2 run title @s actionbar [{"text":"East = ","color":"white","bold":true},{"text":"$(east)","color":"white","bold":true}]
$execute if score @s ts_walls matches 3 run title @s actionbar [{"text":"North = ","color":"white","bold":true},{"text":"$(north)","color":"white","bold":true}]
$execute if score @s ts_walls matches 4 run title @s actionbar [{"text":"South = ","color":"white","bold":true},{"text":"$(south)","color":"white","bold":true}]
$execute if score @s ts_walls matches 5 run title @s actionbar [{"text":"Up = ","color":"white","bold":true},{"text":"$(up)","color":"white","bold":true}]



$setblock ~ ~ ~ $(id)[east=$(east),west=$(west),north=$(north),south=$(south),up=$(up),waterlogged=$(waterlogged)] strict



