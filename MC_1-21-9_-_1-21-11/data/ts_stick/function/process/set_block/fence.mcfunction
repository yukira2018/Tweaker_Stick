$execute if block ~ ~ ~ minecraft:acacia_fence run setblock ~ ~ ~ minecraft:acacia_fence[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:bamboo_fence run setblock ~ ~ ~ minecraft:bamboo_fence[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:birch_fence run setblock ~ ~ ~ minecraft:birch_fence[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:cherry_fence run setblock ~ ~ ~ minecraft:cherry_fence[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:crimson_fence run setblock ~ ~ ~ minecraft:crimson_fence[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:dark_oak_fence run setblock ~ ~ ~ minecraft:dark_oak_fence[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:jungle_fence run setblock ~ ~ ~ minecraft:jungle_fence[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:mangrove_fence run setblock ~ ~ ~ minecraft:mangrove_fence[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:nether_brick_fence run setblock ~ ~ ~ minecraft:nether_brick_fence[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:oak_fence run setblock ~ ~ ~ minecraft:oak_fence[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:pale_oak_fence run setblock ~ ~ ~ minecraft:pale_oak_fence[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:spruce_fence run setblock ~ ~ ~ minecraft:spruce_fence[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:warped_fence run setblock ~ ~ ~ minecraft:warped_fence[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict

$execute if score @s ts_fence matches 1 run title @s actionbar [{"text":"East =","color":"white","bold":true},{"text":" $(east)","color":"white","bold": true}]
$execute if score @s ts_fence matches 2 run title @s actionbar [{"text":"West =","color":"white","bold":true},{"text":" $(west)","color":"white","bold": true}]
$execute if score @s ts_fence matches 3 run title @s actionbar [{"text":"North =","color":"white","bold":true},{"text":" $(north)","color":"white","bold": true}]
$execute if score @s ts_fence matches 4 run title @s actionbar [{"text":"South =","color":"white","bold":true},{"text":" $(south)","color":"white","bold": true}]

