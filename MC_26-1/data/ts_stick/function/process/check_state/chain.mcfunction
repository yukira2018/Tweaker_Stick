#get_data
function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/axis with entity @s
function ts_stick:process/block_states/waterlogged with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".chain.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".chain.axis set from storage ts_stick:pack_data players."$(UUID)".temp.axis
$data modify storage ts_stick:pack_data players."$(UUID)".chain.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".chain.recent_state run data modify storage ts_stick:pack_data players."$(UUID)".chain.recent_state set from storage ts_stick:pack_data players."$(UUID)".chain.axis

$execute if block ~ ~ ~ #ts_stick:chain[axis=x] if data storage ts_stick:pack_data players."$(UUID)".chain{recent_state:"x"} run return run \
    function ts_stick:process/data_cycle/chain with entity @s

$execute if block ~ ~ ~ #ts_stick:chain[axis=y] if data storage ts_stick:pack_data players."$(UUID)".chain{recent_state:"y"} run return run \
    function ts_stick:process/data_cycle/chain with entity @s

$execute if block ~ ~ ~ #ts_stick:chain[axis=z] if data storage ts_stick:pack_data players."$(UUID)".chain{recent_state:"z"} run return run \
    function ts_stick:process/data_cycle/chain with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".chain.axis set from storage ts_stick:pack_data players."$(UUID)".chain.recent_state

$function ts_stick:process/set_block/chain with storage ts_stick:pack_data players."$(UUID)".chain