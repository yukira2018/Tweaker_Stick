execute unless score @s ts_campfire matches 1.. run scoreboard players set @s ts_campfire 1

$execute if block ~ ~ ~ #minecraft:campfires[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.facing set value "north"
$execute if block ~ ~ ~ #minecraft:campfires[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.facing set value "east"
$execute if block ~ ~ ~ #minecraft:campfires[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.facing set value "west"
$execute if block ~ ~ ~ #minecraft:campfires[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.facing set value "south"
$execute if block ~ ~ ~ #minecraft:campfires[lit=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.lit set value "true"
$execute if block ~ ~ ~ #minecraft:campfires[lit=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.lit set value "false"
$execute if block ~ ~ ~ #minecraft:campfires[signal_fire=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.signal_fire set value "true"
$execute if block ~ ~ ~ #minecraft:campfires[signal_fire=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.signal_fire set value "false"
$execute if block ~ ~ ~ #minecraft:campfires[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.waterlogged set value "true"
$execute if block ~ ~ ~ #minecraft:campfires[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.waterlogged set value "false"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".campfire.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".campfire.facing


$execute if score @s ts_campfire matches 1 if block ~ ~ ~ #minecraft:campfires[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".campfire{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/campfire with entity @s
$execute if score @s ts_campfire matches 1 if block ~ ~ ~ #minecraft:campfires[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".campfire{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/campfire with entity @s
$execute if score @s ts_campfire matches 1 if block ~ ~ ~ #minecraft:campfires[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".campfire{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/campfire with entity @s
$execute if score @s ts_campfire matches 1 if block ~ ~ ~ #minecraft:campfires[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".campfire{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/campfire with entity @s

$execute if score @s ts_campfire matches 1 run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.facing set from storage ts_stick:blockstatev4 players."$(UUID)".campfire.recent_state_facing

$execute if score @s ts_campfire matches 2 if block ~ ~ ~ #minecraft:campfires[lit=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.lit set value "false"
$execute if score @s ts_campfire matches 2 if block ~ ~ ~ #minecraft:campfires[lit=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.lit set value "true"

$execute if score @s ts_campfire matches 3 if block ~ ~ ~ #minecraft:campfires[signal_fire=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.signal_fire set value "false"
$execute if score @s ts_campfire matches 3 if block ~ ~ ~ #minecraft:campfires[signal_fire=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.signal_fire set value "true"


$function ts_stick:process/set_block/campfire with storage ts_stick:blockstatev4 players."$(UUID)".campfire

