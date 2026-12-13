function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/mode with entity @s
function ts_stick:process/block_states/powered with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".comparator.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".comparator.mode set from storage ts_stick:pack_data players."$(UUID)".temp.mode
$data modify storage ts_stick:pack_data players."$(UUID)".comparator.powered set from storage ts_stick:pack_data players."$(UUID)".temp.powered

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".comparator.recent_state_facing run \
    data modify storage ts_stick:pack_data players."$(UUID)".comparator.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".comparator.facing

$execute if block ~ ~ ~ minecraft:comparator[facing=north] if data storage ts_stick:pack_data players."$(UUID)".comparator{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/comparator with entity @s
$execute if block ~ ~ ~ minecraft:comparator[facing=east] if data storage ts_stick:pack_data players."$(UUID)".comparator{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/comparator with entity @s
$execute if block ~ ~ ~ minecraft:comparator[facing=west] if data storage ts_stick:pack_data players."$(UUID)".comparator{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/comparator with entity @s
$execute if block ~ ~ ~ minecraft:comparator[facing=south] if data storage ts_stick:pack_data players."$(UUID)".comparator{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/comparator with entity @s

$execute run data modify storage ts_stick:pack_data players."$(UUID)".comparator.facing set from storage ts_stick:pack_data players."$(UUID)".comparator.recent_state_facing

$function ts_stick:process/set_block/comparator with storage ts_stick:pack_data players."$(UUID)".comparator
