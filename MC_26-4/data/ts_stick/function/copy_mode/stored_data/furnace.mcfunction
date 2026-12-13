execute unless score @s ts_furnace matches 1.. run scoreboard players set @s ts_furnace 1

#get_data
$execute if block ~ ~ ~ #ts_stick:ts_furnace[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".furnace.facing set value north
$execute if block ~ ~ ~ #ts_stick:ts_furnace[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".furnace.facing set value south
$execute if block ~ ~ ~ #ts_stick:ts_furnace[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".furnace.facing set value east
$execute if block ~ ~ ~ #ts_stick:ts_furnace[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".furnace.facing set value west

$execute if block ~ ~ ~ #ts_stick:ts_furnace[lit=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".furnace.lit set value "false"
$execute if block ~ ~ ~ #ts_stick:ts_furnace[lit=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".furnace.lit set value "true"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".furnace.recent_state run data modify storage ts_stick:blockstatev4 players."$(UUID)".furnace.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".furnace.facing

#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_furnace=1}] if block ~ ~ ~ #ts_stick:ts_furnace[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".furnace{recent_state:"north"} run return run \
    function ts_stick:process/data_cycle/furnace with entity @s
$execute if entity @s[scores={ts_furnace=1}] if block ~ ~ ~ #ts_stick:ts_furnace[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".furnace{recent_state:"south"} run return run \
    function ts_stick:process/data_cycle/furnace with entity @s
$execute if entity @s[scores={ts_furnace=1}] if block ~ ~ ~ #ts_stick:ts_furnace[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".furnace{recent_state:"east"} run return run \
    function ts_stick:process/data_cycle/furnace with entity @s
$execute if entity @s[scores={ts_furnace=1}] if block ~ ~ ~ #ts_stick:ts_furnace[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".furnace{recent_state:"west"} run return run \
    function ts_stick:process/data_cycle/furnace with entity @s

$execute if entity @s[scores={ts_furnace=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".furnace.facing set from storage ts_stick:blockstatev4 players."$(UUID)".furnace.recent_state

$execute if entity @s[scores={ts_furnace=2}] if block ~ ~ ~ #ts_stick:ts_furnace[lit=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".furnace.lit set value "true"
$execute if entity @s[scores={ts_furnace=2}] if block ~ ~ ~ #ts_stick:ts_furnace[lit=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".furnace.lit set value "false"


$function ts_stick:process/set_block/furnace with storage ts_stick:blockstatev4 players."$(UUID)".furnace