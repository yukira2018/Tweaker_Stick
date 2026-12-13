$execute if block ~ ~ ~ minecraft:wildflowers[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.facing set value "north"
$execute if block ~ ~ ~ minecraft:wildflowers[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.facing set value "east"
$execute if block ~ ~ ~ minecraft:wildflowers[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.facing set value "west"
$execute if block ~ ~ ~ minecraft:wildflowers[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.facing set value "south"

$execute if block ~ ~ ~ minecraft:wildflowers[flower_amount=1] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.flower_amount set value 1
$execute if block ~ ~ ~ minecraft:wildflowers[flower_amount=2] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.flower_amount set value 2
$execute if block ~ ~ ~ minecraft:wildflowers[flower_amount=3] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.flower_amount set value 3
$execute if block ~ ~ ~ minecraft:wildflowers[flower_amount=4] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.flower_amount set value 4

$data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.id set value "minecraft:wildflowers"