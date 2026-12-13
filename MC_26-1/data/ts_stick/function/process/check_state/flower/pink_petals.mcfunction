function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/flower_amount with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".pink_petals.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".pink_petals.flower_amount set from storage ts_stick:pack_data players."$(UUID)".temp.flower_amount

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp


$execute unless data storage ts_stick:pack_data players."$(UUID)".pink_petals.recent_state_facing run \
    data modify storage ts_stick:pack_data players."$(UUID)".pink_petals.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".pink_petals.facing

$execute if block ~ ~ ~ minecraft:pink_petals[facing=north] if data storage ts_stick:pack_data players."$(UUID)".pink_petals{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/flower/pink_petals with entity @s

$execute if block ~ ~ ~ minecraft:pink_petals[facing=east] if data storage ts_stick:pack_data players."$(UUID)".pink_petals{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/flower/pink_petals with entity @s

$execute if block ~ ~ ~ minecraft:pink_petals[facing=west] if data storage ts_stick:pack_data players."$(UUID)".pink_petals{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/flower/pink_petals with entity @s

$execute if block ~ ~ ~ minecraft:pink_petals[facing=south] if data storage ts_stick:pack_data players."$(UUID)".pink_petals{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/flower/pink_petals with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".pink_petals.facing set from storage ts_stick:pack_data players."$(UUID)".pink_petals.recent_state_facing

$function ts_stick:process/set_block/flower/pink_petals with storage ts_stick:pack_data players."$(UUID)".pink_petals