function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/delay with entity @s
function ts_stick:process/block_states/locked with entity @s
function ts_stick:process/block_states/powered with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".repeater.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".repeater.delay set from storage ts_stick:pack_data players."$(UUID)".temp.delay
$data modify storage ts_stick:pack_data players."$(UUID)".repeater.locked set from storage ts_stick:pack_data players."$(UUID)".temp.locked
$data modify storage ts_stick:pack_data players."$(UUID)".repeater.powered set from storage ts_stick:pack_data players."$(UUID)".temp.powered

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp


$execute unless data storage ts_stick:pack_data players."$(UUID)".repeater.recent_state_facing run \
    data modify storage ts_stick:pack_data players."$(UUID)".repeater.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".repeater.facing

$execute if block ~ ~ ~ minecraft:repeater[facing=north] if data storage ts_stick:pack_data players."$(UUID)".repeater{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/repeater with entity @s
$execute if block ~ ~ ~ minecraft:repeater[facing=east] if data storage ts_stick:pack_data players."$(UUID)".repeater{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/repeater with entity @s
$execute if block ~ ~ ~ minecraft:repeater[facing=west] if data storage ts_stick:pack_data players."$(UUID)".repeater{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/repeater with entity @s
$execute if block ~ ~ ~ minecraft:repeater[facing=south] if data storage ts_stick:pack_data players."$(UUID)".repeater{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/repeater with entity @s
 
$data modify storage ts_stick:pack_data players."$(UUID)".repeater.facing set from storage ts_stick:pack_data players."$(UUID)".repeater.recent_state_facing

$function ts_stick:process/set_block/repeater with storage ts_stick:pack_data players."$(UUID)".repeater



