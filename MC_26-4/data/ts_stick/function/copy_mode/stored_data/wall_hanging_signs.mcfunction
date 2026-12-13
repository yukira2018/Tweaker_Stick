#get data

$execute if block ~ ~ ~ #ts_stick:wall_hanging_signs[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.facing set value north
$execute if block ~ ~ ~ #ts_stick:wall_hanging_signs[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.facing set value south
$execute if block ~ ~ ~ #ts_stick:wall_hanging_signs[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.facing set value east
$execute if block ~ ~ ~ #ts_stick:wall_hanging_signs[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.facing set value west
$execute if block ~ ~ ~ #ts_stick:wall_hanging_signs[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.waterlogged set value "true"
$execute if block ~ ~ ~ #ts_stick:wall_hanging_signs[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.waterlogged set value "false"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.recent_state run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.facing

$execute if block ~ ~ ~ #ts_stick:wall_hanging_signs[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs{recent_state:"north"} run return run \
    function ts_stick:process/data_cycle/wall_hanging_signs with entity @s
$execute if block ~ ~ ~ #ts_stick:wall_hanging_signs[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs{recent_state:"south"} run return run \
    function ts_stick:process/data_cycle/wall_hanging_signs with entity @s
$execute if block ~ ~ ~ #ts_stick:wall_hanging_signs[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs{recent_state:"east"} run return run \
    function ts_stick:process/data_cycle/wall_hanging_signs with entity @s
$execute if block ~ ~ ~ #ts_stick:wall_hanging_signs[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs{recent_state:"west"} run return run \
    function ts_stick:process/data_cycle/wall_hanging_signs with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.facing set from storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs.recent_state

$function ts_stick:process/set_block/wall_hanging_signs with storage ts_stick:blockstatev4 players."$(UUID)".wall_hanging_signs