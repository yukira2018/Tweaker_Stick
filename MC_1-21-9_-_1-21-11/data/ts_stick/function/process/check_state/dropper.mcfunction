$execute if block ~ ~ ~ minecraft:dropper[facing=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.facing set value up
$execute if block ~ ~ ~ minecraft:dropper[facing=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.facing set value down
$execute if block ~ ~ ~ minecraft:dropper[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.facing set value north
$execute if block ~ ~ ~ minecraft:dropper[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.facing set value east
$execute if block ~ ~ ~ minecraft:dropper[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.facing set value south
$execute if block ~ ~ ~ minecraft:dropper[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.facing set value west
$execute if block ~ ~ ~ minecraft:dropper[triggered=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.triggered set value "false"
$execute if block ~ ~ ~ minecraft:dropper[triggered=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.triggered set value "true"


$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".dropper.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".dropper.facing

$execute if block ~ ~ ~ minecraft:dropper[facing=up] if data storage ts_stick:blockstatev4 players."$(UUID)".dropper{recent_state_facing:"up"} run return run \
    function ts_stick:process/data_cycle/dropper with entity @s
$execute if block ~ ~ ~ minecraft:dropper[facing=down] if data storage ts_stick:blockstatev4 players."$(UUID)".dropper{recent_state_facing:"down"} run return run \
    function ts_stick:process/data_cycle/dropper with entity @s
$execute if block ~ ~ ~ minecraft:dropper[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".dropper{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/dropper with entity @s
$execute if block ~ ~ ~ minecraft:dropper[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".dropper{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/dropper with entity @s
$execute if block ~ ~ ~ minecraft:dropper[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".dropper{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/dropper with entity @s
$execute if block ~ ~ ~ minecraft:dropper[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".dropper{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/dropper with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.facing set from storage ts_stick:blockstatev4 players."$(UUID)".dropper.recent_state_facing

$function ts_stick:process/set_block/dropper with storage ts_stick:blockstatev4 players."$(UUID)".dropper