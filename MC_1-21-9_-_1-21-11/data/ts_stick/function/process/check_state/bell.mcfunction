execute unless score @s ts_bell matches 1.. run scoreboard players set @s ts_bell 1

#get_data
$execute if block ~ ~ ~ minecraft:bell[attachment=floor] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.attachment set value floor
$execute if block ~ ~ ~ minecraft:bell[attachment=ceiling] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.attachment set value ceiling
$execute if block ~ ~ ~ minecraft:bell[attachment=single_wall] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.attachment set value single_wall
$execute if block ~ ~ ~ minecraft:bell[attachment=double_wall] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.attachment set value double_wall

$execute if block ~ ~ ~ minecraft:bell[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.facing set value north
$execute if block ~ ~ ~ minecraft:bell[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.facing set value south
$execute if block ~ ~ ~ minecraft:bell[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.facing set value west
$execute if block ~ ~ ~ minecraft:bell[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.facing set value east

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".bell.recent_state_attachment run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.recent_state_attachment set from storage ts_stick:blockstatev4 players."$(UUID)".bell.attachment
$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".bell.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".bell.facing


#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_bell=1}] if block ~ ~ ~ minecraft:bell[attachment=floor] if data storage ts_stick:blockstatev4 players."$(UUID)".bell{recent_state_attachment:"floor"} run return run \
    function ts_stick:process/data_cycle/bell with entity @s

$execute if entity @s[scores={ts_bell=1}] if block ~ ~ ~ minecraft:bell[attachment=ceiling] if data storage ts_stick:blockstatev4 players."$(UUID)".bell{recent_state_attachment:"ceiling"} run return run \
    function ts_stick:process/data_cycle/bell with entity @s

$execute if entity @s[scores={ts_bell=1}] if block ~ ~ ~ minecraft:bell[attachment=single_wall] if data storage ts_stick:blockstatev4 players."$(UUID)".bell{recent_state_attachment:"single_wall"} run return run \
    function ts_stick:process/data_cycle/bell with entity @s

$execute if entity @s[scores={ts_bell=1}] if block ~ ~ ~ minecraft:bell[attachment=double_wall] if data storage ts_stick:blockstatev4 players."$(UUID)".bell{recent_state_attachment:"double_wall"} run return run \
    function ts_stick:process/data_cycle/bell with entity @s

$execute if entity @s[scores={ts_bell=2}] if block ~ ~ ~ minecraft:bell[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".bell{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/bell with entity @s

$execute if entity @s[scores={ts_bell=2}] if block ~ ~ ~ minecraft:bell[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".bell{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/bell with entity @s

$execute if entity @s[scores={ts_bell=2}] if block ~ ~ ~ minecraft:bell[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".bell{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/bell with entity @s

$execute if entity @s[scores={ts_bell=2}] if block ~ ~ ~ minecraft:bell[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".bell{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/bell with entity @s

$execute if entity @s[scores={ts_bell=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.attachment set from storage ts_stick:blockstatev4 players."$(UUID)".bell.recent_state_attachment
$execute if entity @s[scores={ts_bell=2}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.facing set from storage ts_stick:blockstatev4 players."$(UUID)".bell.recent_state_facing

$function ts_stick:process/set_block/bell with storage ts_stick:blockstatev4 players."$(UUID)".bell