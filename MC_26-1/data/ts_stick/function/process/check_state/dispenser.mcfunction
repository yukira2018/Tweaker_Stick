function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/triggered with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".dispenser.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".dispenser.triggered set from storage ts_stick:pack_data players."$(UUID)".temp.triggered

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".dispenser.recent_state_facing run \
    data modify storage ts_stick:pack_data players."$(UUID)".dispenser.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".dispenser.facing

$execute if block ~ ~ ~ minecraft:dispenser[facing=up] if data storage ts_stick:pack_data players."$(UUID)".dispenser{recent_state_facing:"up"} run return run \
    function ts_stick:process/data_cycle/dispenser with entity @s
$execute if block ~ ~ ~ minecraft:dispenser[facing=down] if data storage ts_stick:pack_data players."$(UUID)".dispenser{recent_state_facing:"down"} run return run \
    function ts_stick:process/data_cycle/dispenser with entity @s
$execute if block ~ ~ ~ minecraft:dispenser[facing=north] if data storage ts_stick:pack_data players."$(UUID)".dispenser{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/dispenser with entity @s
$execute if block ~ ~ ~ minecraft:dispenser[facing=east] if data storage ts_stick:pack_data players."$(UUID)".dispenser{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/dispenser with entity @s
$execute if block ~ ~ ~ minecraft:dispenser[facing=south] if data storage ts_stick:pack_data players."$(UUID)".dispenser{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/dispenser with entity @s
$execute if block ~ ~ ~ minecraft:dispenser[facing=west] if data storage ts_stick:pack_data players."$(UUID)".dispenser{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/dispenser with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".dispenser.facing set from storage ts_stick:pack_data players."$(UUID)".dispenser.recent_state_facing

$function ts_stick:process/set_block/dispenser with storage ts_stick:pack_data players."$(UUID)".dispenser