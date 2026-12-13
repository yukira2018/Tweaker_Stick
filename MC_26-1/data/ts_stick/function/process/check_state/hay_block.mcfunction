function ts_stick:process/block_states/axis with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".hay_block.axis set from storage ts_stick:pack_data players."$(UUID)".temp.axis

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".hay_block.recent_state_axis run \
    data modify storage ts_stick:pack_data players."$(UUID)".hay_block.recent_state_axis set from storage ts_stick:pack_data players."$(UUID)".hay_block.axis

$execute if block ~ ~ ~ minecraft:hay_block[axis=x] if data storage ts_stick:pack_data players."$(UUID)".hay_block{recent_state_axis:"x"} run return run \
    function ts_stick:process/data_cycle/hay_block with entity @s
$execute if block ~ ~ ~ minecraft:hay_block[axis=y] if data storage ts_stick:pack_data players."$(UUID)".hay_block{recent_state_axis:"y"} run return run \
    function ts_stick:process/data_cycle/hay_block with entity @s
$execute if block ~ ~ ~ minecraft:hay_block[axis=z] if data storage ts_stick:pack_data players."$(UUID)".hay_block{recent_state_axis:"z"} run return run \
    function ts_stick:process/data_cycle/hay_block with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".hay_block.axis set from storage ts_stick:pack_data players."$(UUID)".hay_block.recent_state_axis

$function ts_stick:process/set_block/hay_block with storage ts_stick:pack_data players."$(UUID)".hay_block