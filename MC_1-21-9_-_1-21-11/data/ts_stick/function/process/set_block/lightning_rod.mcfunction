$execute if block ~ ~ ~ minecraft:lightning_rod run setblock ~ ~ ~ minecraft:lightning_rod[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:exposed_lightning_rod run setblock ~ ~ ~ minecraft:exposed_lightning_rod[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:weathered_lightning_rod run setblock ~ ~ ~ minecraft:weathered_lightning_rod[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:oxidized_lightning_rod run setblock ~ ~ ~ minecraft:oxidized_lightning_rod[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:waxed_lightning_rod run setblock ~ ~ ~ minecraft:waxed_lightning_rod[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:waxed_exposed_lightning_rod run setblock ~ ~ ~ minecraft:waxed_exposed_lightning_rod[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:waxed_weathered_lightning_rod run setblock ~ ~ ~ minecraft:waxed_weathered_lightning_rod[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:waxed_oxidized_lightning_rod run setblock ~ ~ ~ minecraft:waxed_oxidized_lightning_rod[facing=$(facing),waterlogged=$(waterlogged)] strict



$title @s actionbar [{text:"Facing: ",bold:1b},{text:"$(facing)",bold:1b}]

