$execute if block ~ ~ ~ minecraft:dispenser[facing=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.facing set value up
$execute if block ~ ~ ~ minecraft:dispenser[facing=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.facing set value down
$execute if block ~ ~ ~ minecraft:dispenser[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.facing set value north
$execute if block ~ ~ ~ minecraft:dispenser[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.facing set value east
$execute if block ~ ~ ~ minecraft:dispenser[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.facing set value south
$execute if block ~ ~ ~ minecraft:dispenser[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.facing set value west
$execute if block ~ ~ ~ minecraft:dispenser[triggered=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.triggered set value "false"
$execute if block ~ ~ ~ minecraft:dispenser[triggered=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.triggered set value "true"


$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".dispenser.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".dispenser.facing

$execute if block ~ ~ ~ minecraft:dispenser[facing=up] if data storage ts_stick:blockstatev4 players."$(UUID)".dispenser{recent_state_facing:"up"} run return run \
    function ts_stick:process/data_cycle/dispenser with entity @s
$execute if block ~ ~ ~ minecraft:dispenser[facing=down] if data storage ts_stick:blockstatev4 players."$(UUID)".dispenser{recent_state_facing:"down"} run return run \
    function ts_stick:process/data_cycle/dispenser with entity @s
$execute if block ~ ~ ~ minecraft:dispenser[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".dispenser{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/dispenser with entity @s
$execute if block ~ ~ ~ minecraft:dispenser[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".dispenser{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/dispenser with entity @s
$execute if block ~ ~ ~ minecraft:dispenser[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".dispenser{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/dispenser with entity @s
$execute if block ~ ~ ~ minecraft:dispenser[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".dispenser{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/dispenser with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.facing set from storage ts_stick:blockstatev4 players."$(UUID)".dispenser.recent_state_facing

$function ts_stick:process/set_block/dispenser with storage ts_stick:blockstatev4 players."$(UUID)".dispenser