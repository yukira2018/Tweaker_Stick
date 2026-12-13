$setblock ~ ~ ~ grindstone[face=$(face),facing=$(facing)] strict

$execute if score @s ts_grindstone matches 1 run title @s actionbar [{"text":"Face =","color":"white","bold":true},{"text":" $(face)","color":"white","bold": true}]
$execute if score @s ts_grindstone matches 2 run title @s actionbar [{"text":"Facing =","color":"white","bold":true},{"text":" $(facing)","color":"white","bold": true}]

