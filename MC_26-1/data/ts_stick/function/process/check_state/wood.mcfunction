function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/axis with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".wood.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".wood.axis set from storage ts_stick:pack_data players."$(UUID)".temp.axis

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".wood.recent_state run \
    data modify storage ts_stick:pack_data players."$(UUID)".wood.recent_state set from storage ts_stick:pack_data players."$(UUID)".wood.axis

$execute if block ~ ~ ~ #ts_stick:wood[axis=x] if data storage ts_stick:pack_data players."$(UUID)".wood{recent_state:"x"} run return run \
    function ts_stick:process/data_cycle/wood with entity @s
$execute if block ~ ~ ~ #ts_stick:wood[axis=y] if data storage ts_stick:pack_data players."$(UUID)".wood{recent_state:"y"} run return run \
    function ts_stick:process/data_cycle/wood with entity @s
$execute if block ~ ~ ~ #ts_stick:wood[axis=z] if data storage ts_stick:pack_data players."$(UUID)".wood{recent_state:"z"} run return run \
    function ts_stick:process/data_cycle/wood with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".wood.axis set from storage ts_stick:pack_data players."$(UUID)".wood.recent_state

$function ts_stick:process/set_block/wood with storage ts_stick:pack_data players."$(UUID)".wood