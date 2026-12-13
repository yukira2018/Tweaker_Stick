function ts_stick:process/block_states/shape with entity @s
function ts_stick:process/block_states/waterlogged with entity @s
function ts_stick:process/block_states/powered with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".activator_rail.shape set from storage ts_stick:pack_data players."$(UUID)".temp.shape
$data modify storage ts_stick:pack_data players."$(UUID)".activator_rail.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged
$data modify storage ts_stick:pack_data players."$(UUID)".activator_rail.powered set from storage ts_stick:pack_data players."$(UUID)".temp.powered

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".activator_rail.recent_state_shape run \
    data modify storage ts_stick:pack_data players."$(UUID)".activator_rail.recent_state_shape set from storage ts_stick:pack_data players."$(UUID)".activator_rail.shape


$execute if block ~ ~ ~ minecraft:activator_rail[shape=north_south] if data storage ts_stick:pack_data players."$(UUID)".activator_rail{recent_state_shape:"north_south"} run return run \
    function ts_stick:process/data_cycle/activator_rail with entity @s
$execute if block ~ ~ ~ minecraft:activator_rail[shape=east_west] if data storage ts_stick:pack_data players."$(UUID)".activator_rail{recent_state_shape:"east_west"} run return run \
    function ts_stick:process/data_cycle/activator_rail with entity @s
$execute if block ~ ~ ~ minecraft:activator_rail[shape=ascending_east] if data storage ts_stick:pack_data players."$(UUID)".activator_rail{recent_state_shape:"ascending_east"} run return run \
    function ts_stick:process/data_cycle/activator_rail with entity @s
$execute if block ~ ~ ~ minecraft:activator_rail[shape=ascending_west] if data storage ts_stick:pack_data players."$(UUID)".activator_rail{recent_state_shape:"ascending_west"} run return run \
    function ts_stick:process/data_cycle/activator_rail with entity @s
$execute if block ~ ~ ~ minecraft:activator_rail[shape=ascending_north] if data storage ts_stick:pack_data players."$(UUID)".activator_rail{recent_state_shape:"ascending_north"} run return run \
    function ts_stick:process/data_cycle/activator_rail with entity @s
$execute if block ~ ~ ~ minecraft:activator_rail[shape=ascending_south] if data storage ts_stick:pack_data players."$(UUID)".activator_rail{recent_state_shape:"ascending_south"} run return run \
    function ts_stick:process/data_cycle/activator_rail with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".activator_rail.shape set from storage ts_stick:pack_data players."$(UUID)".activator_rail.recent_state_shape

$function ts_stick:process/set_block/activator_rail with storage ts_stick:pack_data players."$(UUID)".activator_rail