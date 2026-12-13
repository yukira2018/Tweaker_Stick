function ts_stick:process/block_states/axis with entity @s


$data modify storage ts_stick:pack_data players."$(UUID)".polished_basalt.axis set from storage ts_stick:pack_data players."$(UUID)".polished_basalt.temp.axis

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".polished_basalt.recent_state_axis run \
    data modify storage ts_stick:pack_data players."$(UUID)".polished_basalt.recent_state_axis set from storage ts_stick:pack_data players."$(UUID)".polished_basalt.axis

$execute if block ~ ~ ~ minecraft:polished_basalt[axis=y] if data storage ts_stick:pack_data players."$(UUID)".polished_basalt{recent_state_axis:"y"} run return run \
    function ts_stick:process/data_cycle/polished_basalt with entity @s
$execute if block ~ ~ ~ minecraft:polished_basalt[axis=x] if data storage ts_stick:pack_data players."$(UUID)".polished_basalt{recent_state_axis:"x"} run return run \
    function ts_stick:process/data_cycle/polished_basalt with entity @s
$execute if block ~ ~ ~ minecraft:polished_basalt[axis=z] if data storage ts_stick:pack_data players."$(UUID)".polished_basalt{recent_state_axis:"z"} run return run \
    function ts_stick:process/data_cycle/polished_basalt with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".polished_basalt.axis set from storage ts_stick:pack_data players."$(UUID)".polished_basalt.recent_state_axis

$function ts_stick:process/set_block/polished_basalt with storage ts_stick:pack_data players."$(UUID)".polished_basalt