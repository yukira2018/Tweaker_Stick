execute unless score @s ts_gates matches 1.. run scoreboard players set @s ts_gates 1

#get_data
$execute if block ~ ~ ~ #minecraft:fence_gates[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".gates.facing set value north
$execute if block ~ ~ ~ #minecraft:fence_gates[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".gates.facing set value south
$execute if block ~ ~ ~ #minecraft:fence_gates[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".gates.facing set value east
$execute if block ~ ~ ~ #minecraft:fence_gates[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".gates.facing set value west

$execute if block ~ ~ ~ #minecraft:fence_gates[in_wall=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".gates.in_wall set value "false"
$execute if block ~ ~ ~ #minecraft:fence_gates[in_wall=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".gates.in_wall set value "true"

$execute if block ~ ~ ~ #minecraft:fence_gates[open=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".gates.open set value "false"
$execute if block ~ ~ ~ #minecraft:fence_gates[open=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".gates.open set value "true"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".gates.recent_state run data modify storage ts_stick:blockstatev4 players."$(UUID)".gates.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".gates.facing

#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_gates=1}] if block ~ ~ ~ #minecraft:fence_gates[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".gates{recent_state:"north"} run return run \
    function ts_stick:process/data_cycle/gates with entity @s
$execute if entity @s[scores={ts_gates=1}] if block ~ ~ ~ #minecraft:fence_gates[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".gates{recent_state:"east"} run return run \
    function ts_stick:process/data_cycle/gates with entity @s
$execute if entity @s[scores={ts_gates=1}] if block ~ ~ ~ #minecraft:fence_gates[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".gates{recent_state:"west"} run return run \
    function ts_stick:process/data_cycle/gates with entity @s
$execute if entity @s[scores={ts_gates=1}] if block ~ ~ ~ #minecraft:fence_gates[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".gates{recent_state:"south"} run return run \
    function ts_stick:process/data_cycle/gates with entity @s

$execute if entity @s[scores={ts_gates=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".gates.facing set from storage ts_stick:blockstatev4 players."$(UUID)".gates.recent_state

$execute if entity @s[scores={ts_gates=2}] if block ~ ~ ~ #minecraft:fence_gates[in_wall=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".gates.in_wall set value "true"
$execute if entity @s[scores={ts_gates=2}] if block ~ ~ ~ #minecraft:fence_gates[in_wall=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".gates.in_wall set value "false"

$execute if entity @s[scores={ts_gates=3}] if block ~ ~ ~ #minecraft:fence_gates[open=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".gates.open set value "true"
$execute if entity @s[scores={ts_gates=3}] if block ~ ~ ~ #minecraft:fence_gates[open=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".gates.open set value "false"

$function ts_stick:process/set_block/gates with storage ts_stick:blockstatev4 players."$(UUID)".gates