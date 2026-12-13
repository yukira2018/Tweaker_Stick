$execute if block ~ ~ ~ minecraft:glass_pane run setblock ~ ~ ~ minecraft:glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:black_stained_glass_pane run setblock ~ ~ ~ minecraft:black_stained_glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:blue_stained_glass_pane run setblock ~ ~ ~ minecraft:blue_stained_glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:brown_stained_glass_pane run setblock ~ ~ ~ minecraft:brown_stained_glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:cyan_stained_glass_pane run setblock ~ ~ ~ minecraft:cyan_stained_glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:gray_stained_glass_pane run setblock ~ ~ ~ minecraft:gray_stained_glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:green_stained_glass_pane run setblock ~ ~ ~ minecraft:green_stained_glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:light_blue_stained_glass_pane run setblock ~ ~ ~ minecraft:light_blue_stained_glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:light_gray_stained_glass_pane run setblock ~ ~ ~ minecraft:light_gray_stained_glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:lime_stained_glass_pane run setblock ~ ~ ~ minecraft:lime_stained_glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:magenta_stained_glass_pane run setblock ~ ~ ~ minecraft:magenta_stained_glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:orange_stained_glass_pane run setblock ~ ~ ~ minecraft:orange_stained_glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:pink_stained_glass_pane run setblock ~ ~ ~ minecraft:pink_stained_glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:purple_stained_glass_pane run setblock ~ ~ ~ minecraft:purple_stained_glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:red_stained_glass_pane run setblock ~ ~ ~ minecraft:red_stained_glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:white_stained_glass_pane run setblock ~ ~ ~ minecraft:white_stained_glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:yellow_stained_glass_pane run setblock ~ ~ ~ minecraft:yellow_stained_glass_pane[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:iron_bars run setblock ~ ~ ~ minecraft:iron_bars[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:copper_bars run setblock ~ ~ ~ minecraft:copper_bars[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:waxed_copper_bars run setblock ~ ~ ~ minecraft:waxed_copper_bars[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:exposed_copper_bars run setblock ~ ~ ~ minecraft:exposed_copper_bars[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:waxed_exposed_copper_bars run setblock ~ ~ ~ minecraft:waxed_exposed_copper_bars[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:weathered_copper_bars run setblock ~ ~ ~ minecraft:weathered_copper_bars[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:waxed_weathered_copper_bars run setblock ~ ~ ~ minecraft:waxed_weathered_copper_bars[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:oxidized_copper_bars run setblock ~ ~ ~ minecraft:oxidized_copper_bars[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:waxed_oxidized_copper_bars run setblock ~ ~ ~ minecraft:waxed_oxidized_copper_bars[east=$(east),west=$(west),north=$(north),south=$(south),waterlogged=$(waterlogged)] strict


$execute if score @s ts_panebars matches 1 run title @s actionbar [{"text":"West =","color":"white","bold":true},{"text":" $(west)","color":"white","bold": true}]
$execute if score @s ts_panebars matches 2 run title @s actionbar [{"text":"East =","color":"white","bold":true},{"text":" $(east)","color":"white","bold": true}]
$execute if score @s ts_panebars matches 3 run title @s actionbar [{"text":"North =","color":"white","bold":true},{"text":" $(north)","color":"white","bold": true}]
$execute if score @s ts_panebars matches 4 run title @s actionbar [{"text":"South =","color":"white","bold":true},{"text":" $(south)","color":"white","bold": true}]

