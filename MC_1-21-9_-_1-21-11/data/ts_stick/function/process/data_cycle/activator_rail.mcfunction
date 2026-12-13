$execute if block ~ ~ ~ minecraft:activator_rail[shape=north_south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".activator_rail.shape set value east_west
$execute if block ~ ~ ~ minecraft:activator_rail[shape=east_west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".activator_rail.shape set value ascending_east
$execute if block ~ ~ ~ minecraft:activator_rail[shape=ascending_east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".activator_rail.shape set value ascending_west
$execute if block ~ ~ ~ minecraft:activator_rail[shape=ascending_west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".activator_rail.shape set value ascending_north
$execute if block ~ ~ ~ minecraft:activator_rail[shape=ascending_north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".activator_rail.shape set value ascending_south
$execute if block ~ ~ ~ minecraft:activator_rail[shape=ascending_south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".activator_rail.shape set value north_south

$data modify storage ts_stick:blockstatev4 players."$(UUID)".activator_rail.recent_state_shape set from storage ts_stick:blockstatev4 players."$(UUID)".activator_rail.shape

$function ts_stick:process/set_block/activator_rail with storage ts_stick:blockstatev4 players."$(UUID)".activator_rail