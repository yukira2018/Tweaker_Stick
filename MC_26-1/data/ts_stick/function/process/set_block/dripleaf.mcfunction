$setblock ~ ~ ~ minecraft:big_dripleaf[facing=$(facing),tilt=$(tilt),waterlogged=$(waterlogged)] strict

$execute if score @s ts_dripleaf matches 1 run title @s actionbar [{"text":"Facing = ","color":"white","bold":true},{"text":"$(facing)","color":"white","bold":true}]
$execute if score @s ts_dripleaf matches 2 run title @s actionbar [{"text":"Tilt = ","color":"white","bold":true},{"text":"$(tilt)","color":"white","bold":true}]

