$execute if block ~ ~ ~ #ts_stick:wall_hanging_signs[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.facing set value east
$execute if block ~ ~ ~ #ts_stick:wall_hanging_signs[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.facing set value west
$execute if block ~ ~ ~ #ts_stick:wall_hanging_signs[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.facing set value south
$execute if block ~ ~ ~ #ts_stick:wall_hanging_signs[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.facing set value north

$data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.facing

$function ts_stick:process/set_block/wall_hanging_signs with storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs
