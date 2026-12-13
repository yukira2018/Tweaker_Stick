function ts_stick:process/block_states/axis with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".verdant.axis set from storage ts_stick:pack_data players."$(UUID)".temp.axis

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".verdant.recent_state_axis run \
    data modify storage ts_stick:pack_data players."$(UUID)".verdant.recent_state_axis set from storage ts_stick:pack_data players."$(UUID)".verdant.axis

$execute if block ~ ~ ~ minecraft:verdant_froglight[axis=x] if data storage ts_stick:pack_data players."$(UUID)".verdant{recent_state_axis:"x"} run return run \
    function ts_stick:process/data_cycle/froglights/verdant with entity @s
$execute if block ~ ~ ~ minecraft:verdant_froglight[axis=y] if data storage ts_stick:pack_data players."$(UUID)".verdant{recent_state_axis:"y"} run return run \
    function ts_stick:process/data_cycle/froglights/verdant with entity @s
$execute if block ~ ~ ~ minecraft:verdant_froglight[axis=z] if data storage ts_stick:pack_data players."$(UUID)".verdant{recent_state_axis:"z"} run return run \
    function ts_stick:process/data_cycle/froglights/verdant with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".verdant.axis set from storage ts_stick:pack_data players."$(UUID)".verdant.recent_state_axis

$function ts_stick:process/set_block/froglights/verdant with storage ts_stick:pack_data players."$(UUID)".verdant