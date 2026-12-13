$execute if block ~ ~ ~ minecraft:iron_chain run setblock ~ ~ ~ minecraft:iron_chain[waterlogged=$(waterlogged),axis=$(axis)] strict
$execute if block ~ ~ ~ minecraft:copper_chain run setblock ~ ~ ~ minecraft:copper_chain[waterlogged=$(waterlogged),axis=$(axis)] strict
$execute if block ~ ~ ~ minecraft:exposed_copper_chain run setblock ~ ~ ~ minecraft:exposed_copper_chain[waterlogged=$(waterlogged),axis=$(axis)] strict
$execute if block ~ ~ ~ minecraft:weathered_copper_chain run setblock ~ ~ ~ minecraft:weathered_copper_chain[waterlogged=$(waterlogged),axis=$(axis)] strict
$execute if block ~ ~ ~ minecraft:oxidized_copper_chain run setblock ~ ~ ~ minecraft:oxidized_copper_chain[waterlogged=$(waterlogged),axis=$(axis)] strict
$execute if block ~ ~ ~ minecraft:waxed_copper_chain run setblock ~ ~ ~ minecraft:waxed_copper_chain[waterlogged=$(waterlogged),axis=$(axis)] strict
$execute if block ~ ~ ~ minecraft:waxed_exposed_copper_chain run setblock ~ ~ ~ minecraft:waxed_exposed_copper_chain[waterlogged=$(waterlogged),axis=$(axis)] strict
$execute if block ~ ~ ~ minecraft:waxed_weathered_copper_chain run setblock ~ ~ ~ minecraft:waxed_weathered_copper_chain[waterlogged=$(waterlogged),axis=$(axis)] strict
$execute if block ~ ~ ~ minecraft:waxed_oxidized_copper_chain run setblock ~ ~ ~ minecraft:waxed_oxidized_copper_chain[waterlogged=$(waterlogged),axis=$(axis)] strict


$title @s actionbar [{text:"Axis: ",bold:1b},{text:"$(axis)",bold:1b}]
