$execute if block ~ ~ ~ minecraft:barrel[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.facing set value down
$execute if block ~ ~ ~ minecraft:barrel[facing=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.facing set value up
$execute if block ~ ~ ~ minecraft:barrel[facing=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.facing set value west
$execute if block ~ ~ ~ minecraft:barrel[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.facing set value south
$execute if block ~ ~ ~ minecraft:barrel[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.facing set value north

#history
$data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".barrel.facing

$function ts_stick:process/set_block/barrel with storage ts_stick:blockstatev4 players."$(UUID)".barrel
