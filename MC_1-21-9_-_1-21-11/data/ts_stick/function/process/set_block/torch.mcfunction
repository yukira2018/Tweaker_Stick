$execute if block ~ ~ ~ minecraft:redstone_wall_torch run setblock ~ ~ ~ minecraft:redstone_wall_torch[facing=$(facing)] strict
$execute if block ~ ~ ~ minecraft:soul_wall_torch run setblock ~ ~ ~ minecraft:soul_wall_torch[facing=$(facing)] strict
$execute if block ~ ~ ~ minecraft:wall_torch run setblock ~ ~ ~ minecraft:wall_torch[facing=$(facing)] strict
$execute if block ~ ~ ~ minecraft:copper_wall_torch run setblock ~ ~ ~ minecraft:copper_wall_torch[facing=$(facing)] strict

$title @s actionbar [{"text":"Facing = ","color":"white","bold":true},{"text":"$(facing)","color":"white","bold":true}]

