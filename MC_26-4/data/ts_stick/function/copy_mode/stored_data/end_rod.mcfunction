#get data
$execute if block ~ ~ ~ minecraft:end_rod[facing=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".end_rod.facing set value up
$execute if block ~ ~ ~ minecraft:end_rod[facing=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".end_rod.facing set value down
$execute if block ~ ~ ~ minecraft:end_rod[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".end_rod.facing set value north
$execute if block ~ ~ ~ minecraft:end_rod[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".end_rod.facing set value east
$execute if block ~ ~ ~ minecraft:end_rod[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".end_rod.facing set value south
$execute if block ~ ~ ~ minecraft:end_rod[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".end_rod.facing set value west

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".end_rod.recent_state run data modify storage ts_stick:blockstatev4 players."$(UUID)".end_rod.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".end_rod.facing

$execute if block ~ ~ ~ minecraft:end_rod[facing=up] if data storage ts_stick:blockstatev4 players."$(UUID)".end_rod{recent_state:"up"} run return run \
    function ts_stick:process/data_cycle/end_rod with entity @s

$execute if block ~ ~ ~ minecraft:end_rod[facing=down] if data storage ts_stick:blockstatev4 players."$(UUID)".end_rod{recent_state:"down"} run return run \
    function ts_stick:process/data_cycle/end_rod with entity @s

$execute if block ~ ~ ~ minecraft:end_rod[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".end_rod{recent_state:"north"} run return run \
    function ts_stick:process/data_cycle/end_rod with entity @s

$execute if block ~ ~ ~ minecraft:end_rod[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".end_rod{recent_state:"east"} run return run \
    function ts_stick:process/data_cycle/end_rod with entity @s

$execute if block ~ ~ ~ minecraft:end_rod[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".end_rod{recent_state:"south"} run return run \
    function ts_stick:process/data_cycle/end_rod with entity @s

$execute if block ~ ~ ~ minecraft:end_rod[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".end_rod{recent_state:"west"} run return run \
    function ts_stick:process/data_cycle/end_rod with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".end_rod.facing set from storage ts_stick:blockstatev4 players."$(UUID)".end_rod.recent_state

$function ts_stick:process/set_block/end_rod with storage ts_stick:blockstatev4 players."$(UUID)".end_rod