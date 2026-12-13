$execute if block ~ ~ ~ minecraft:acacia_trapdoor run setblock ~ ~ ~ minecraft:acacia_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:birch_trapdoor run setblock ~ ~ ~ minecraft:birch_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:dark_oak_trapdoor run setblock ~ ~ ~ minecraft:dark_oak_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:pale_oak_trapdoor run setblock ~ ~ ~ minecraft:pale_oak_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:jungle_trapdoor run setblock ~ ~ ~ minecraft:jungle_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:oak_trapdoor run setblock ~ ~ ~ minecraft:oak_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:spruce_trapdoor run setblock ~ ~ ~ minecraft:spruce_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:crimson_trapdoor run setblock ~ ~ ~ minecraft:crimson_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:warped_trapdoor run setblock ~ ~ ~ minecraft:warped_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:mangrove_trapdoor run setblock ~ ~ ~ minecraft:mangrove_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:bamboo_trapdoor run setblock ~ ~ ~ minecraft:bamboo_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:cherry_trapdoor run setblock ~ ~ ~ minecraft:cherry_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:iron_trapdoor run setblock ~ ~ ~ minecraft:iron_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:copper_trapdoor run setblock ~ ~ ~ minecraft:copper_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:exposed_copper_trapdoor run setblock ~ ~ ~ minecraft:exposed_copper_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:weathered_copper_trapdoor run setblock ~ ~ ~ minecraft:weathered_copper_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:oxidized_copper_trapdoor run setblock ~ ~ ~ minecraft:oxidized_copper_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:waxed_copper_trapdoor run setblock ~ ~ ~ minecraft:waxed_copper_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:waxed_exposed_copper_trapdoor run setblock ~ ~ ~ minecraft:waxed_exposed_copper_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:waxed_weathered_copper_trapdoor run setblock ~ ~ ~ minecraft:waxed_weathered_copper_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:waxed_oxidized_copper_trapdoor run setblock ~ ~ ~ minecraft:waxed_oxidized_copper_trapdoor[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged)] strict

$execute if score @s ts_trapdoor matches 1 run title @s actionbar [{text:"Facing = ",color:"white",bold:1b},{text:"$(facing)",color:"white",bold:1b}]
$execute if score @s ts_trapdoor matches 2 run title @s actionbar [{text:"Half = ",color:"white",bold:1b},{text:"$(half)",color:"white",bold:1b}]
$execute if score @s ts_trapdoor matches 3 run title @s actionbar [{text:"Open = ",color:"white",bold:1b},{text:"$(open)",color:"white",bold:1b}]

