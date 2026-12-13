execute unless score @s ts_barrel matches 1.. run scoreboard players set @s ts_barrel 1

#get_data
$execute if block ~ ~ ~ minecraft:barrel[open=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.open set value "false"
$execute if block ~ ~ ~ minecraft:barrel[open=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.open set value "true"

$execute if block ~ ~ ~ minecraft:barrel[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.facing set value north
$execute if block ~ ~ ~ minecraft:barrel[facing=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.facing set value down
$execute if block ~ ~ ~ minecraft:barrel[facing=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.facing set value up
$execute if block ~ ~ ~ minecraft:barrel[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.facing set value west
$execute if block ~ ~ ~ minecraft:barrel[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.facing set value south

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".barrel.recent_state run data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".barrel.facing


#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_barrel=1}] if block ~ ~ ~ minecraft:barrel[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".barrel{recent_state:"north"} run return run \
    function ts_stick:process/data_cycle/barrel with entity @s

$execute if entity @s[scores={ts_barrel=1}] if block ~ ~ ~ minecraft:barrel[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".barrel{recent_state:"south"} run return run \
    function ts_stick:process/data_cycle/barrel with entity @s

$execute if entity @s[scores={ts_barrel=1}] if block ~ ~ ~ minecraft:barrel[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".barrel{recent_state:"east"} run return run \
    function ts_stick:process/data_cycle/barrel with entity @s

$execute if entity @s[scores={ts_barrel=1}] if block ~ ~ ~ minecraft:barrel[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".barrel{recent_state:"west"} run return run \
    function ts_stick:process/data_cycle/barrel with entity @s

$execute if entity @s[scores={ts_barrel=1}] if block ~ ~ ~ minecraft:barrel[facing=up] if data storage ts_stick:blockstatev4 players."$(UUID)".barrel{recent_state:"up"} run return run \
    function ts_stick:process/data_cycle/barrel with entity @s

$execute if entity @s[scores={ts_barrel=1}] if block ~ ~ ~ minecraft:barrel[facing=down] if data storage ts_stick:blockstatev4 players."$(UUID)".barrel{recent_state:"down"} run return run \
    function ts_stick:process/data_cycle/barrel with entity @s

$execute if entity @s[scores={ts_barrel=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.facing set from storage ts_stick:blockstatev4 players."$(UUID)".barrel.recent_state

$execute if entity @s[scores={ts_barrel=2}] if block ~ ~ ~ minecraft:barrel[open=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.open set value "true"
$execute if entity @s[scores={ts_barrel=2}] if block ~ ~ ~ minecraft:barrel[open=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".barrel.open set value "false"

$function ts_stick:process/set_block/barrel with storage ts_stick:blockstatev4 players."$(UUID)".barrel