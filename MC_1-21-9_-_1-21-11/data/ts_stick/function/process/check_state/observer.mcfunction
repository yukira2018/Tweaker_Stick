$execute if block ~ ~ ~ minecraft:observer[facing=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".observer.facing set value up
$execute if block ~ ~ ~ minecraft:observer[facing=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".observer.facing set value down
$execute if block ~ ~ ~ minecraft:observer[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".observer.facing set value north
$execute if block ~ ~ ~ minecraft:observer[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".observer.facing set value east
$execute if block ~ ~ ~ minecraft:observer[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".observer.facing set value south
$execute if block ~ ~ ~ minecraft:observer[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".observer.facing set value west

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".observer.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".observer.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".observer.facing

$execute if block ~ ~ ~ minecraft:observer[facing=up] if data storage ts_stick:blockstatev4 players."$(UUID)".observer{recent_state_facing:"up"} run return run \
    function ts_stick:process/data_cycle/observer with entity @s
$execute if block ~ ~ ~ minecraft:observer[facing=down] if data storage ts_stick:blockstatev4 players."$(UUID)".observer{recent_state_facing:"down"} run return run \
    function ts_stick:process/data_cycle/observer with entity @s
$execute if block ~ ~ ~ minecraft:observer[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".observer{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/observer with entity @s
$execute if block ~ ~ ~ minecraft:observer[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".observer{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/observer with entity @s
$execute if block ~ ~ ~ minecraft:observer[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".observer{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/observer with entity @s
$execute if block ~ ~ ~ minecraft:observer[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".observer{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/observer with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".observer.facing set from storage ts_stick:blockstatev4 players."$(UUID)".observer.recent_state_facing

$function ts_stick:process/set_block/observer with storage ts_stick:blockstatev4 players."$(UUID)".observer