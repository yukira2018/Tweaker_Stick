function ts_stick:process/block_states/shape with entity @s
function ts_stick:process/block_states/waterlogged with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".rail.shape set from storage ts_stick:pack_data players."$(UUID)".temp.shape
$data modify storage ts_stick:pack_data players."$(UUID)".rail.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".rail.recent_state_shape run \
    data modify storage ts_stick:pack_data players."$(UUID)".rail.recent_state_shape set from storage ts_stick:pack_data players."$(UUID)".rail.shape

$execute if block ~ ~ ~ minecraft:rail[shape=north_south] if data storage ts_stick:pack_data players."$(UUID)".rail{recent_state_shape:"north_south"} run return run \
    function ts_stick:process/data_cycle/rail with entity @s
$execute if block ~ ~ ~ minecraft:rail[shape=east_west] if data storage ts_stick:pack_data players."$(UUID)".rail{recent_state_shape:"east_west"} run return run \
    function ts_stick:process/data_cycle/rail with entity @s
$execute if block ~ ~ ~ minecraft:rail[shape=ascending_east] if data storage ts_stick:pack_data players."$(UUID)".rail{recent_state_shape:"ascending_east"} run return run \
    function ts_stick:process/data_cycle/rail with entity @s
$execute if block ~ ~ ~ minecraft:rail[shape=ascending_west] if data storage ts_stick:pack_data players."$(UUID)".rail{recent_state_shape:"ascending_west"} run return run \
    function ts_stick:process/data_cycle/rail with entity @s
$execute if block ~ ~ ~ minecraft:rail[shape=ascending_north] if data storage ts_stick:pack_data players."$(UUID)".rail{recent_state_shape:"ascending_north"} run return run \
    function ts_stick:process/data_cycle/rail with entity @s
$execute if block ~ ~ ~ minecraft:rail[shape=ascending_south] if data storage ts_stick:pack_data players."$(UUID)".rail{recent_state_shape:"ascending_south"} run return run \
    function ts_stick:process/data_cycle/rail with entity @s
$execute if block ~ ~ ~ minecraft:rail[shape=south_east] if data storage ts_stick:pack_data players."$(UUID)".rail{recent_state_shape:"south_east"} run return run \
    function ts_stick:process/data_cycle/rail with entity @s
$execute if block ~ ~ ~ minecraft:rail[shape=south_west] if data storage ts_stick:pack_data players."$(UUID)".rail{recent_state_shape:"south_west"} run return run \
    function ts_stick:process/data_cycle/rail with entity @s
$execute if block ~ ~ ~ minecraft:rail[shape=north_west] if data storage ts_stick:pack_data players."$(UUID)".rail{recent_state_shape:"north_west"} run return run \
    function ts_stick:process/data_cycle/rail with entity @s
$execute if block ~ ~ ~ minecraft:rail[shape=north_east] if data storage ts_stick:pack_data players."$(UUID)".rail{recent_state_shape:"north_east"} run return run \
    function ts_stick:process/data_cycle/rail with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".rail.shape set from storage ts_stick:pack_data players."$(UUID)".rail.recent_state_shape

$function ts_stick:process/set_block/rail with storage ts_stick:pack_data players."$(UUID)".rail