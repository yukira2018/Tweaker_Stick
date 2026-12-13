execute unless score @s ts_grindstone matches 1.. run scoreboard players set @s ts_grindstone 1

$execute if block ~ ~ ~ minecraft:grindstone[face=wall] run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.face set value wall
$execute if block ~ ~ ~ minecraft:grindstone[face=ceiling] run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.face set value ceiling
$execute if block ~ ~ ~ minecraft:grindstone[face=floor] run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.face set value floor

$execute if block ~ ~ ~ minecraft:grindstone[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.facing set value north
$execute if block ~ ~ ~ minecraft:grindstone[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.facing set value east
$execute if block ~ ~ ~ minecraft:grindstone[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.facing set value west
$execute if block ~ ~ ~ minecraft:grindstone[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.facing set value south

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".grindstone.recent_state_face run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.recent_state_face set from storage ts_stick:blockstatev4 players."$(UUID)".grindstone.face
$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".grindstone.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".grindstone.facing


$execute if score @s ts_grindstone matches 1 if block ~ ~ ~ minecraft:grindstone[face=wall] if data storage ts_stick:blockstatev4 players."$(UUID)".grindstone{recent_state_face:"wall"} run return run \
    function ts_stick:process/data_cycle/grindstone with entity @s
$execute if score @s ts_grindstone matches 1 if block ~ ~ ~ minecraft:grindstone[face=ceiling] if data storage ts_stick:blockstatev4 players."$(UUID)".grindstone{recent_state_face:"ceiling"} run return run \
    function ts_stick:process/data_cycle/grindstone with entity @s
$execute if score @s ts_grindstone matches 1 if block ~ ~ ~ minecraft:grindstone[face=floor] if data storage ts_stick:blockstatev4 players."$(UUID)".grindstone{recent_state_face:"floor"} run return run \
    function ts_stick:process/data_cycle/grindstone with entity @s

$execute if score @s ts_grindstone matches 2 if block ~ ~ ~ minecraft:grindstone[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".grindstone{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/grindstone with entity @s
$execute if score @s ts_grindstone matches 2 if block ~ ~ ~ minecraft:grindstone[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".grindstone{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/grindstone with entity @s
$execute if score @s ts_grindstone matches 2 if block ~ ~ ~ minecraft:grindstone[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".grindstone{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/grindstone with entity @s
$execute if score @s ts_grindstone matches 2 if block ~ ~ ~ minecraft:grindstone[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".grindstone{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/grindstone with entity @s

$execute if score @s ts_grindstone matches 1 run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.face set from storage ts_stick:blockstatev4 players."$(UUID)".grindstone.recent_state_face
$execute if score @s ts_grindstone matches 2 run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.facing set from storage ts_stick:blockstatev4 players."$(UUID)".grindstone.recent_state_facing

$function ts_stick:process/set_block/grindstone with storage ts_stick:blockstatev4 players."$(UUID)".grindstone



