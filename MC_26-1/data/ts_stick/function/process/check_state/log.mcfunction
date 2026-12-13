function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/axis with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".log.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".log.axis set from storage ts_stick:pack_data players."$(UUID)".temp.axis

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".log.recent_state run \
    data modify storage ts_stick:pack_data players."$(UUID)".log.recent_state set from storage ts_stick:pack_data players."$(UUID)".log.axis

$execute if block ~ ~ ~ #ts_stick:log[axis=x] if data storage ts_stick:pack_data players."$(UUID)".log{recent_state:"x"} run return run \
    function ts_stick:process/data_cycle/log with entity @s
$execute if block ~ ~ ~ #ts_stick:log[axis=y] if data storage ts_stick:pack_data players."$(UUID)".log{recent_state:"y"} run return run \
    function ts_stick:process/data_cycle/log with entity @s
$execute if block ~ ~ ~ #ts_stick:log[axis=z] if data storage ts_stick:pack_data players."$(UUID)".log{recent_state:"z"} run return run \
    function ts_stick:process/data_cycle/log with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".log.axis set from storage ts_stick:pack_data players."$(UUID)".log.recent_state

$function ts_stick:process/set_block/log with storage ts_stick:pack_data players."$(UUID)".log