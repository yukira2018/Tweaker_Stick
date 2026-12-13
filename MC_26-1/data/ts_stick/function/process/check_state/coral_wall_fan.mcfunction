function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/waterlogged with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".wall_corals.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".wall_corals.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".wall_corals.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".wall_corals.recent_state_facing run \
data modify storage ts_stick:pack_data players."$(UUID)".wall_corals.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".wall_corals.facing

$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[facing=north] if data storage ts_stick:pack_data players."$(UUID)".wall_corals{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/coral_wall_fan with entity @s
$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[facing=south] if data storage ts_stick:pack_data players."$(UUID)".wall_corals{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/coral_wall_fan with entity @s
$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[facing=east] if data storage ts_stick:pack_data players."$(UUID)".wall_corals{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/coral_wall_fan with entity @s
$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[facing=west] if data storage ts_stick:pack_data players."$(UUID)".wall_corals{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/coral_wall_fan with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".wall_corals.facing set from storage ts_stick:pack_data players."$(UUID)".wall_corals.recent_state_facing

$function ts_stick:process/set_block/coral_wall_fan with storage ts_stick:pack_data players."$(UUID)".wall_corals
