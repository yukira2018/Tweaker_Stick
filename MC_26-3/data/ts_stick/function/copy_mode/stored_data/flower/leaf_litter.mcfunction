$execute if block ~ ~ ~ minecraft:leaf_litter[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.facing set value "north"
$execute if block ~ ~ ~ minecraft:leaf_litter[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.facing set value "east"
$execute if block ~ ~ ~ minecraft:leaf_litter[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.facing set value "west"
$execute if block ~ ~ ~ minecraft:leaf_litter[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.facing set value "south"

$execute if block ~ ~ ~ minecraft:leaf_litter[segment_amount=1] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.segment_amount set value "1"
$execute if block ~ ~ ~ minecraft:leaf_litter[segment_amount=2] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.segment_amount set value "2"
$execute if block ~ ~ ~ minecraft:leaf_litter[segment_amount=3] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.segment_amount set value "3"
$execute if block ~ ~ ~ minecraft:leaf_litter[segment_amount=4] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.segment_amount set value "4"

$data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.id set value "minecraft:leaf_litter"
