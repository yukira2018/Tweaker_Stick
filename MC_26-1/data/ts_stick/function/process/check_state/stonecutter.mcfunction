function ts_stick:process/block_states/facing with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".stonecutter.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".stonecutter.recent_state_facing run \
    data modify storage ts_stick:pack_data players."$(UUID)".stonecutter.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".stonecutter.facing

$execute if block ~ ~ ~ minecraft:stonecutter[facing=north] if data storage ts_stick:pack_data players."$(UUID)".stonecutter{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/stonecutter with entity @s
$execute if block ~ ~ ~ minecraft:stonecutter[facing=east] if data storage ts_stick:pack_data players."$(UUID)".stonecutter{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/stonecutter with entity @s
$execute if block ~ ~ ~ minecraft:stonecutter[facing=west] if data storage ts_stick:pack_data players."$(UUID)".stonecutter{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/stonecutter with entity @s
$execute if block ~ ~ ~ minecraft:stonecutter[facing=south] if data storage ts_stick:pack_data players."$(UUID)".stonecutter{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/stonecutter with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".stonecutter.facing set from storage ts_stick:pack_data players."$(UUID)".stonecutter.recent_state_facing

$function ts_stick:process/set_block/stonecutter with storage ts_stick:pack_data players."$(UUID)".stonecutter



