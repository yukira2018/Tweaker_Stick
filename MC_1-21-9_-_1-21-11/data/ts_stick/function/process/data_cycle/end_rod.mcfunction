$execute if block ~ ~ ~ minecraft:end_rod[facing=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".end_rod.facing set value down
$execute if block ~ ~ ~ minecraft:end_rod[facing=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".end_rod.facing set value north
$execute if block ~ ~ ~ minecraft:end_rod[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".end_rod.facing set value east
$execute if block ~ ~ ~ minecraft:end_rod[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".end_rod.facing set value south
$execute if block ~ ~ ~ minecraft:end_rod[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".end_rod.facing set value west
$execute if block ~ ~ ~ minecraft:end_rod[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".end_rod.facing set value up

#set recent state
$data modify storage ts_stick:blockstatev4 players."$(UUID)".end_rod.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".end_rod.facing

$function ts_stick:process/set_block/end_rod with storage ts_stick:blockstatev4 players."$(UUID)".end_rod
