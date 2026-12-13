$execute if block ~ ~ ~ minecraft:leaf_litter[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.facing set value "north"
$execute if block ~ ~ ~ minecraft:leaf_litter[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.facing set value "east"
$execute if block ~ ~ ~ minecraft:leaf_litter[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.facing set value "west"
$execute if block ~ ~ ~ minecraft:leaf_litter[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.facing set value "south"

$execute if block ~ ~ ~ minecraft:leaf_litter[segment_amount=1] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.segment_amount set value "1"
$execute if block ~ ~ ~ minecraft:leaf_litter[segment_amount=2] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.segment_amount set value "2"
$execute if block ~ ~ ~ minecraft:leaf_litter[segment_amount=3] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.segment_amount set value "3"
$execute if block ~ ~ ~ minecraft:leaf_litter[segment_amount=4] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.segment_amount set value "4"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.facing

$execute if block ~ ~ ~ minecraft:leaf_litter[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/flower/leaf_litter with entity @s

$execute if block ~ ~ ~ minecraft:leaf_litter[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/flower/leaf_litter with entity @s

$execute if block ~ ~ ~ minecraft:leaf_litter[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/flower/leaf_litter with entity @s

$execute if block ~ ~ ~ minecraft:leaf_litter[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/flower/leaf_litter with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.facing set from storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.recent_state_facing

$function ts_stick:process/set_block/flower/leaf_litter with storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter