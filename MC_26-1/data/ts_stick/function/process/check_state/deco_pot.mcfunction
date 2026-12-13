function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/waterlogged with entity @s
function ts_stick:process/block_states/cracked with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".decorated_pot.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".decorated_pot.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged
$data modify storage ts_stick:pack_data players."$(UUID)".decorated_pot.cracked set from storage ts_stick:pack_data players."$(UUID)".temp.cracked

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".decorated_pot.recent_state run \
    data modify storage ts_stick:pack_data players."$(UUID)".decorated_pot.recent_state set from storage ts_stick:pack_data players."$(UUID)".decorated_pot.facing

$execute if block ~ ~ ~ minecraft:decorated_pot[facing=north] if data storage ts_stick:pack_data players."$(UUID)".decorated_pot{recent_state:"north"} run return run \
    function ts_stick:process/data_cycle/deco_pot with entity @s
$execute if block ~ ~ ~ minecraft:decorated_pot[facing=east] if data storage ts_stick:pack_data players."$(UUID)".decorated_pot{recent_state:"east"} run return run \
    function ts_stick:process/data_cycle/deco_pot with entity @s
$execute if block ~ ~ ~ minecraft:decorated_pot[facing=west] if data storage ts_stick:pack_data players."$(UUID)".decorated_pot{recent_state:"west"} run return run \
    function ts_stick:process/data_cycle/deco_pot with entity @s
$execute if block ~ ~ ~ minecraft:decorated_pot[facing=south] if data storage ts_stick:pack_data players."$(UUID)".decorated_pot{recent_state:"south"} run return run \
    function ts_stick:process/data_cycle/deco_pot with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".decorated_pot.facing set from storage ts_stick:pack_data players."$(UUID)".decorated_pot.recent_state

$function ts_stick:process/set_block/deco_pot with storage ts_stick:pack_data players."$(UUID)".decorated_pot


