

$execute if block ~ ~ ~ minecraft:lantern run setblock ~ ~ ~ minecraft:lantern[hanging=$(hanging),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:soul_lantern run setblock ~ ~ ~ minecraft:soul_lantern[hanging=$(hanging),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:copper_lantern run setblock ~ ~ ~ minecraft:copper_lantern[hanging=$(hanging),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:waxed_copper_lantern run setblock ~ ~ ~ minecraft:waxed_copper_lantern[hanging=$(hanging),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:exposed_copper_lantern run setblock ~ ~ ~ minecraft:exposed_copper_lantern[hanging=$(hanging),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:waxed_exposed_copper_lantern run setblock ~ ~ ~ minecraft:waxed_exposed_copper_lantern[hanging=$(hanging),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:weathered_copper_lantern run setblock ~ ~ ~ minecraft:weathered_copper_lantern[hanging=$(hanging),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:waxed_weathered_copper_lantern run setblock ~ ~ ~ minecraft:waxed_weathered_copper_lantern[hanging=$(hanging),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:oxidized_copper_lantern run setblock ~ ~ ~ minecraft:oxidized_copper_lantern[hanging=$(hanging),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:waxed_oxidized_copper_lantern run setblock ~ ~ ~ minecraft:waxed_oxidized_copper_lantern[hanging=$(hanging),waterlogged=$(waterlogged)] strict

$title @s actionbar [{"text":"Hanging =","color":"white","bold":true},{"text":" $(hanging)","color":"white","bold": true}]

