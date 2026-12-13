$execute if block ~ ~ ~ minecraft:attached_pumpkin_stem run setblock ~ ~ ~ minecraft:attached_pumpkin_stem[facing=$(facing)] strict
$execute if block ~ ~ ~ minecraft:attached_melon_stem run setblock ~ ~ ~ minecraft:attached_melon_stem[facing=$(facing)] strict

$title @s actionbar "Facing = $(facing)"
