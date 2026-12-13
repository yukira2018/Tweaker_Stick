$setblock ~ ~ ~ $(id)[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict


$execute if score @s ts_panebars matches 1 run title @s actionbar [{"text":"West =","color":"white","bold":true},{"text":" $(west)","color":"white","bold": true}]
$execute if score @s ts_panebars matches 2 run title @s actionbar [{"text":"East =","color":"white","bold":true},{"text":" $(east)","color":"white","bold": true}]
$execute if score @s ts_panebars matches 3 run title @s actionbar [{"text":"North =","color":"white","bold":true},{"text":" $(north)","color":"white","bold": true}]
$execute if score @s ts_panebars matches 4 run title @s actionbar [{"text":"South =","color":"white","bold":true},{"text":" $(south)","color":"white","bold": true}]

