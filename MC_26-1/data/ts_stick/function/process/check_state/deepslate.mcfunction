function ts_stick:process/block_states/axis with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".deepslate.axis set from storage ts_stick:pack_data players."$(UUID)".temp.axis

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".deepslate.recent_state run \
    data modify storage ts_stick:pack_data players."$(UUID)".deepslate.recent_state set from storage ts_stick:pack_data players."$(UUID)".deepslate.axis


#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if block ~ ~ ~ minecraft:deepslate[axis=x] if data storage ts_stick:pack_data players."$(UUID)".deepslate{recent_state:"x"} run return run \
    function ts_stick:process/data_cycle/deepslate with entity @s

$execute if block ~ ~ ~ minecraft:deepslate[axis=y] if data storage ts_stick:pack_data players."$(UUID)".deepslate{recent_state:"y"} run return run \
    function ts_stick:process/data_cycle/deepslate with entity @s

$execute if block ~ ~ ~ minecraft:deepslate[axis=z] if data storage ts_stick:pack_data players."$(UUID)".deepslate{recent_state:"z"} run return run \
    function ts_stick:process/data_cycle/deepslate with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".deepslate.axis set from storage ts_stick:pack_data players."$(UUID)".deepslate.recent_state

$function ts_stick:process/set_block/deepslate with storage ts_stick:pack_data players."$(UUID)".deepslate

