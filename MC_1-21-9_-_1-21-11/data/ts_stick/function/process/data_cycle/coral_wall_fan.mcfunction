$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.facing set value south
$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.facing set value east
$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.facing set value west
$execute if block ~ ~ ~ #ts_stick:coral_wall_fan[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.facing set value north

$data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".wall_corals.facing

$function ts_stick:process/set_block/coral_wall_fan with storage ts_stick:blockstatev4 players."$(UUID)".wall_corals
