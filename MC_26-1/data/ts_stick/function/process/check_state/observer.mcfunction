function ts_stick:process/block_states/facing with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".observer.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".observer.recent_state_facing run \
    data modify storage ts_stick:pack_data players."$(UUID)".observer.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".observer.facing

$execute if block ~ ~ ~ minecraft:observer[facing=up] if data storage ts_stick:pack_data players."$(UUID)".observer{recent_state_facing:"up"} run return run \
    function ts_stick:process/data_cycle/observer with entity @s
$execute if block ~ ~ ~ minecraft:observer[facing=down] if data storage ts_stick:pack_data players."$(UUID)".observer{recent_state_facing:"down"} run return run \
    function ts_stick:process/data_cycle/observer with entity @s
$execute if block ~ ~ ~ minecraft:observer[facing=north] if data storage ts_stick:pack_data players."$(UUID)".observer{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/observer with entity @s
$execute if block ~ ~ ~ minecraft:observer[facing=east] if data storage ts_stick:pack_data players."$(UUID)".observer{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/observer with entity @s
$execute if block ~ ~ ~ minecraft:observer[facing=south] if data storage ts_stick:pack_data players."$(UUID)".observer{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/observer with entity @s
$execute if block ~ ~ ~ minecraft:observer[facing=west] if data storage ts_stick:pack_data players."$(UUID)".observer{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/observer with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".observer.facing set from storage ts_stick:pack_data players."$(UUID)".observer.recent_state_facing

$function ts_stick:process/set_block/observer with storage ts_stick:pack_data players."$(UUID)".observer