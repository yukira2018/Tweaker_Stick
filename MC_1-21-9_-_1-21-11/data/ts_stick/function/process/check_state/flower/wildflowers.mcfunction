$execute if block ~ ~ ~ minecraft:wildflowers[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.facing set value "north"
$execute if block ~ ~ ~ minecraft:wildflowers[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.facing set value "east"
$execute if block ~ ~ ~ minecraft:wildflowers[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.facing set value "west"
$execute if block ~ ~ ~ minecraft:wildflowers[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.facing set value "south"

$execute if block ~ ~ ~ minecraft:wildflowers[flower_amount=1] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.flower_amount set value 1
$execute if block ~ ~ ~ minecraft:wildflowers[flower_amount=2] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.flower_amount set value 2
$execute if block ~ ~ ~ minecraft:wildflowers[flower_amount=3] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.flower_amount set value 3
$execute if block ~ ~ ~ minecraft:wildflowers[flower_amount=4] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.flower_amount set value 4


$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.facing

$execute if block ~ ~ ~ minecraft:wildflowers[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".wildflowers{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/flower/wildflowers with entity @s

$execute if block ~ ~ ~ minecraft:wildflowers[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".wildflowers{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/flower/wildflowers with entity @s

$execute if block ~ ~ ~ minecraft:wildflowers[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".wildflowers{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/flower/wildflowers with entity @s

$execute if block ~ ~ ~ minecraft:wildflowers[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".wildflowers{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/flower/wildflowers with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.facing set from storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.recent_state_facing

$function ts_stick:process/set_block/flower/wildflowers with storage ts_stick:blockstatev4 players."$(UUID)".wildflowers

