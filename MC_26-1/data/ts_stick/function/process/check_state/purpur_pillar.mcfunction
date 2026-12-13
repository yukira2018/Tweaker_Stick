function ts_stick:process/block_states/axis with entity @s
$data modify storage ts_stick:pack_data players."$(UUID)".purpur_pillar.axis set from storage ts_stick:pack_data players."$(UUID)".temp.axis

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".purpur_pillar.recent_state_axis run \
    data modify storage ts_stick:pack_data players."$(UUID)".purpur_pillar.recent_state_axis set from storage ts_stick:pack_data players."$(UUID)".purpur_pillar.axis

$execute if block ~ ~ ~ minecraft:purpur_pillar[axis=y] if data storage ts_stick:pack_data players."$(UUID)".purpur_pillar{recent_state_axis:"y"} run return run \
    function ts_stick:process/data_cycle/purpur_pillar with entity @s
$execute if block ~ ~ ~ minecraft:purpur_pillar[axis=x] if data storage ts_stick:pack_data players."$(UUID)".purpur_pillar{recent_state_axis:"x"} run return run \
    function ts_stick:process/data_cycle/purpur_pillar with entity @s
$execute if block ~ ~ ~ minecraft:purpur_pillar[axis=z] if data storage ts_stick:pack_data players."$(UUID)".purpur_pillar{recent_state_axis:"z"} run return run \
    function ts_stick:process/data_cycle/purpur_pillar with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".purpur_pillar.axis set from storage ts_stick:pack_data players."$(UUID)".purpur_pillar.recent_state_axis

$function ts_stick:process/set_block/purpur_pillar with storage ts_stick:pack_data players."$(UUID)".purpur_pillar