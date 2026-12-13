
$execute if block ~ ~ ~ minecraft:comparator[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".comparator.facing set value "north"
$execute if block ~ ~ ~ minecraft:comparator[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".comparator.facing set value "east"
$execute if block ~ ~ ~ minecraft:comparator[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".comparator.facing set value "west"
$execute if block ~ ~ ~ minecraft:comparator[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".comparator.facing set value "south"

$execute if block ~ ~ ~ minecraft:comparator[mode=compare] run data modify storage ts_stick:blockstatev4 players."$(UUID)".comparator.mode set value "compare"
$execute if block ~ ~ ~ minecraft:comparator[mode=subtract] run data modify storage ts_stick:blockstatev4 players."$(UUID)".comparator.mode set value "subtract"

$execute if block ~ ~ ~ minecraft:comparator[powered=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".comparator.powered set value "true"
$execute if block ~ ~ ~ minecraft:comparator[powered=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".comparator.powered set value "false"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".comparator.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".comparator.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".comparator.facing

$execute if block ~ ~ ~ minecraft:comparator[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".comparator{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/comparator with entity @s
$execute if block ~ ~ ~ minecraft:comparator[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".comparator{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/comparator with entity @s
$execute if block ~ ~ ~ minecraft:comparator[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".comparator{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/comparator with entity @s
$execute if block ~ ~ ~ minecraft:comparator[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".comparator{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/comparator with entity @s

$execute run data modify storage ts_stick:blockstatev4 players."$(UUID)".comparator.facing set from storage ts_stick:blockstatev4 players."$(UUID)".comparator.recent_state_facing

$function ts_stick:process/set_block/comparator with storage ts_stick:blockstatev4 players."$(UUID)".comparator
