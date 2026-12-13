function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/powered with entity @s
function ts_stick:process/block_states/has_book with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".lectern.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".lectern.powered set from storage ts_stick:pack_data players."$(UUID)".temp.powered
$data modify storage ts_stick:pack_data players."$(UUID)".lectern.has_book set from storage ts_stick:pack_data players."$(UUID)".temp.has_book

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".lectern.recent_state_facing run \
    data modify storage ts_stick:pack_data players."$(UUID)".lectern.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".lectern.facing

$execute if block ~ ~ ~ minecraft:lectern[facing=north] if data storage ts_stick:pack_data players."$(UUID)".lectern{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/lectern with entity @s
$execute if block ~ ~ ~ minecraft:lectern[facing=east] if data storage ts_stick:pack_data players."$(UUID)".lectern{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/lectern with entity @s
$execute if block ~ ~ ~ minecraft:lectern[facing=west] if data storage ts_stick:pack_data players."$(UUID)".lectern{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/lectern with entity @s
$execute if block ~ ~ ~ minecraft:lectern[facing=south] if data storage ts_stick:pack_data players."$(UUID)".lectern{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/lectern with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".lectern.facing set from storage ts_stick:pack_data players."$(UUID)".lectern.recent_state_facing

$function ts_stick:process/set_block/lectern with storage ts_stick:pack_data players."$(UUID)".lectern
