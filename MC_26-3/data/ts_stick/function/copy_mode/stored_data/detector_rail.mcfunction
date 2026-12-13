$execute if block ~ ~ ~ minecraft:detector_rail[shape=north_south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".detector_rail.shape set value north_south
$execute if block ~ ~ ~ minecraft:detector_rail[shape=east_west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".detector_rail.shape set value east_west
$execute if block ~ ~ ~ minecraft:detector_rail[shape=ascending_east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".detector_rail.shape set value ascending_east
$execute if block ~ ~ ~ minecraft:detector_rail[shape=ascending_west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".detector_rail.shape set value ascending_west
$execute if block ~ ~ ~ minecraft:detector_rail[shape=ascending_north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".detector_rail.shape set value ascending_north
$execute if block ~ ~ ~ minecraft:detector_rail[shape=ascending_south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".detector_rail.shape set value ascending_south

$execute if block ~ ~ ~ minecraft:detector_rail[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".detector_rail.waterlogged set value "false"
$execute if block ~ ~ ~ minecraft:detector_rail[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".detector_rail.waterlogged set value "true"

$execute if block ~ ~ ~ minecraft:detector_rail[powered=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".detector_rail.powered set value "false"
$execute if block ~ ~ ~ minecraft:detector_rail[powered=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".detector_rail.powered set value "true"


$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".detector_rail.recent_state_shape run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".detector_rail.recent_state_shape set from storage ts_stick:blockstatev4 players."$(UUID)".detector_rail.shape


$execute if block ~ ~ ~ minecraft:detector_rail[shape=north_south] if data storage ts_stick:blockstatev4 players."$(UUID)".detector_rail{recent_state_shape:"north_south"} run return run \
    function ts_stick:process/data_cycle/detector_rail with entity @s
$execute if block ~ ~ ~ minecraft:detector_rail[shape=east_west] if data storage ts_stick:blockstatev4 players."$(UUID)".detector_rail{recent_state_shape:"east_west"} run return run \
    function ts_stick:process/data_cycle/detector_rail with entity @s
$execute if block ~ ~ ~ minecraft:detector_rail[shape=ascending_east] if data storage ts_stick:blockstatev4 players."$(UUID)".detector_rail{recent_state_shape:"ascending_east"} run return run \
    function ts_stick:process/data_cycle/detector_rail with entity @s
$execute if block ~ ~ ~ minecraft:detector_rail[shape=ascending_west] if data storage ts_stick:blockstatev4 players."$(UUID)".detector_rail{recent_state_shape:"ascending_west"} run return run \
    function ts_stick:process/data_cycle/detector_rail with entity @s
$execute if block ~ ~ ~ minecraft:detector_rail[shape=ascending_north] if data storage ts_stick:blockstatev4 players."$(UUID)".detector_rail{recent_state_shape:"ascending_north"} run return run \
    function ts_stick:process/data_cycle/detector_rail with entity @s
$execute if block ~ ~ ~ minecraft:detector_rail[shape=ascending_south] if data storage ts_stick:blockstatev4 players."$(UUID)".detector_rail{recent_state_shape:"ascending_south"} run return run \
    function ts_stick:process/data_cycle/detector_rail with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".detector_rail.shape set from storage ts_stick:blockstatev4 players."$(UUID)".detector_rail.recent_state_shape

$function ts_stick:process/set_block/detector_rail with storage ts_stick:blockstatev4 players."$(UUID)".detector_rail