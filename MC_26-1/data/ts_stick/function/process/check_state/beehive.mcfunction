function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/honey_level with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".beehive.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".beehive.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".beehive.honey_level set from storage ts_stick:pack_data players."$(UUID)".temp.honey_level

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".beehive.recent_state_facing run \
    data modify storage ts_stick:pack_data players."$(UUID)".beehive.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".beehive.facing

$execute if block ~ ~ ~ #ts_stick:beehive[facing=north] if data storage ts_stick:pack_data players."$(UUID)".beehive{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/beehive with entity @s
$execute if block ~ ~ ~ #ts_stick:beehive[facing=south] if data storage ts_stick:pack_data players."$(UUID)".beehive{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/beehive with entity @s
$execute if block ~ ~ ~ #ts_stick:beehive[facing=west] if data storage ts_stick:pack_data players."$(UUID)".beehive{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/beehive with entity @s
$execute if block ~ ~ ~ #ts_stick:beehive[facing=east] if data storage ts_stick:pack_data players."$(UUID)".beehive{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/beehive with entity @s


$data modify storage ts_stick:pack_data players."$(UUID)".beehive.facing set from storage ts_stick:pack_data players."$(UUID)".beehive.recent_state_facing

$function ts_stick:process/set_block/beehive with storage ts_stick:pack_data players."$(UUID)".beehive