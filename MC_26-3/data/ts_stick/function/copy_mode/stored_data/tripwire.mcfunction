execute unless score @s ts_tripwire matches 1.. run scoreboard players set @s ts_tripwire 1

#get_data
$execute if block ~ ~ ~ minecraft:tripwire_hook[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.facing set value north
$execute if block ~ ~ ~ minecraft:tripwire_hook[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.facing set value east
$execute if block ~ ~ ~ minecraft:tripwire_hook[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.facing set value west
$execute if block ~ ~ ~ minecraft:tripwire_hook[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.facing set value south


$execute if block ~ ~ ~ minecraft:tripwire_hook[powered=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.powered set value "false"
$execute if block ~ ~ ~ minecraft:tripwire_hook[powered=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.powered set value "true"

$execute if block ~ ~ ~ minecraft:tripwire_hook[attached=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.attached set value "false"
$execute if block ~ ~ ~ minecraft:tripwire_hook[attached=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.attached set value "true"


$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".tripwire.recent_state run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".tripwire.facing


#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_tripwire=1}] if block ~ ~ ~ minecraft:tripwire_hook[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".tripwire{facing:"north"} run return run \
    function ts_stick:process/data_cycle/tripwire with entity @s
$execute if entity @s[scores={ts_tripwire=1}] if block ~ ~ ~ minecraft:tripwire_hook[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".tripwire{facing:"east"} run return run \
    function ts_stick:process/data_cycle/tripwire with entity @s
$execute if entity @s[scores={ts_tripwire=1}] if block ~ ~ ~ minecraft:tripwire_hook[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".tripwire{facing:"west"} run return run \
    function ts_stick:process/data_cycle/tripwire with entity @s
$execute if entity @s[scores={ts_tripwire=1}] if block ~ ~ ~ minecraft:tripwire_hook[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".tripwire{facing:"south"} run return run \
    function ts_stick:process/data_cycle/tripwire with entity @s

$execute if entity @s[scores={ts_tripwire=2}] if block ~ ~ ~ minecraft:tripwire_hook[powered=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.powered set value "true"
$execute if entity @s[scores={ts_tripwire=2}] if block ~ ~ ~ minecraft:tripwire_hook[powered=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.powered set value "false"

$execute if entity @s[scores={ts_tripwire=3}] if block ~ ~ ~ minecraft:tripwire_hook[attached=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.attached set value "true"
$execute if entity @s[scores={ts_tripwire=3}] if block ~ ~ ~ minecraft:tripwire_hook[attached=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.attached set value "false"

$execute if entity @s[scores={ts_tripwire=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.facing set from storage ts_stick:blockstatev4 players."$(UUID)".tripwire.recent_state

$function ts_stick:process/set_block/tripwire with storage ts_stick:blockstatev4 players."$(UUID)".tripwire