$execute if block ~ ~ ~ minecraft:observer[facing=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".observer.facing set value down
$execute if block ~ ~ ~ minecraft:observer[facing=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".observer.facing set value north
$execute if block ~ ~ ~ minecraft:observer[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".observer.facing set value east
$execute if block ~ ~ ~ minecraft:observer[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".observer.facing set value south
$execute if block ~ ~ ~ minecraft:observer[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".observer.facing set value west
$execute if block ~ ~ ~ minecraft:observer[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".observer.facing set value up

$data modify storage ts_stick:blockstatev4 players."$(UUID)".observer.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".observer.facing

$function ts_stick:process/set_block/observer with storage ts_stick:blockstatev4 players."$(UUID)".observer