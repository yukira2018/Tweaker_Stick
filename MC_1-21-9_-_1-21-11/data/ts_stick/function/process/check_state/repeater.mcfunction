$execute if block ~ ~ ~ minecraft:repeater[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".repeater.facing set value "north"
$execute if block ~ ~ ~ minecraft:repeater[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".repeater.facing set value "east"
$execute if block ~ ~ ~ minecraft:repeater[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".repeater.facing set value "west"
$execute if block ~ ~ ~ minecraft:repeater[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".repeater.facing set value "south"

$execute if block ~ ~ ~ minecraft:repeater[delay=1] run data modify storage ts_stick:blockstatev4 players."$(UUID)".repeater.delay set value 1
$execute if block ~ ~ ~ minecraft:repeater[delay=2] run data modify storage ts_stick:blockstatev4 players."$(UUID)".repeater.delay set value 2
$execute if block ~ ~ ~ minecraft:repeater[delay=3] run data modify storage ts_stick:blockstatev4 players."$(UUID)".repeater.delay set value 3
$execute if block ~ ~ ~ minecraft:repeater[delay=4] run data modify storage ts_stick:blockstatev4 players."$(UUID)".repeater.delay set value 4

$execute if block ~ ~ ~ minecraft:repeater[locked=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".repeater.locked set value "false"
$execute if block ~ ~ ~ minecraft:repeater[locked=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".repeater.locked set value "true"

$execute if block ~ ~ ~ minecraft:repeater[powered=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".repeater.powered set value "false"
$execute if block ~ ~ ~ minecraft:repeater[powered=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".repeater.powered set value "true"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".repeater.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".repeater.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".repeater.facing

$execute if block ~ ~ ~ minecraft:repeater[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".repeater{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/repeater with entity @s
$execute if block ~ ~ ~ minecraft:repeater[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".repeater{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/repeater with entity @s
$execute if block ~ ~ ~ minecraft:repeater[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".repeater{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/repeater with entity @s
$execute if block ~ ~ ~ minecraft:repeater[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".repeater{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/repeater with entity @s
 
$data modify storage ts_stick:blockstatev4 players."$(UUID)".repeater.facing set from storage ts_stick:blockstatev4 players."$(UUID)".repeater.recent_state_facing

$function ts_stick:process/set_block/repeater with storage ts_stick:blockstatev4 players."$(UUID)".repeater



