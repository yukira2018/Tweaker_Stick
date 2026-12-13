$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.facing set value north
$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.facing set value south
$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.facing set value east
$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.facing set value west

$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.waterlogged set value "true"
$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.waterlogged set value "false"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.recent_state_facing run \
data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.facing

$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".wall_corals{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/coral_wall_fan with entity @s
$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".wall_corals{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/coral_wall_fan with entity @s
$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".wall_corals{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/coral_wall_fan with entity @s
$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".wall_corals{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/coral_wall_fan with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.facing set from storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.recent_state_facing

$function ts_stick:process/set_block/coral_wall_fan with storage ts_stick:blockstatev4 players."$(UUID)".wall_corals
