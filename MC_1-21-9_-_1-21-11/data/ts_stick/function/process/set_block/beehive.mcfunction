$execute if block ~ ~ ~ minecraft:bee_nest run setblock ~ ~ ~ minecraft:bee_nest[facing=$(facing),honey_level=$(honey_level)] strict
$execute if block ~ ~ ~ minecraft:beehive run setblock ~ ~ ~ minecraft:beehive[facing=$(facing),honey_level=$(honey_level)] strict

$title @s actionbar [{"text":"Facing = ","color":"white","bold":true},{"text":"$(facing)","color":"white","bold":true}]
