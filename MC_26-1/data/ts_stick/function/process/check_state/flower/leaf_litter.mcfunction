function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/segment_amount with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".leaf_litter.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".leaf_litter.segment_amount set from storage ts_stick:pack_data players."$(UUID)".temp.segment_amount

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".leaf_litter.recent_state_facing run \
    data modify storage ts_stick:pack_data players."$(UUID)".leaf_litter.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".leaf_litter.facing

$execute if block ~ ~ ~ minecraft:leaf_litter[facing=north] if data storage ts_stick:pack_data players."$(UUID)".leaf_litter{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/flower/leaf_litter with entity @s

$execute if block ~ ~ ~ minecraft:leaf_litter[facing=east] if data storage ts_stick:pack_data players."$(UUID)".leaf_litter{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/flower/leaf_litter with entity @s

$execute if block ~ ~ ~ minecraft:leaf_litter[facing=west] if data storage ts_stick:pack_data players."$(UUID)".leaf_litter{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/flower/leaf_litter with entity @s

$execute if block ~ ~ ~ minecraft:leaf_litter[facing=south] if data storage ts_stick:pack_data players."$(UUID)".leaf_litter{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/flower/leaf_litter with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".leaf_litter.facing set from storage ts_stick:pack_data players."$(UUID)".leaf_litter.recent_state_facing

$function ts_stick:process/set_block/flower/leaf_litter with storage ts_stick:pack_data players."$(UUID)".leaf_litter