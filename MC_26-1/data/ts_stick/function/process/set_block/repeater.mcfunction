$setblock ~ ~ ~ minecraft:repeater[delay=$(delay),facing=$(facing),locked=$(locked),powered=$(powered)] strict

$title @s actionbar [{"text":"Facing = ","color":"white","bold":true},{"text":"$(facing)","color":"white","bold":true}]