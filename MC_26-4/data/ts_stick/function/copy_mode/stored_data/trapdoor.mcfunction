execute unless score @s ts_trapdoor matches 1.. run scoreboard players set @s ts_trapdoor 1

$execute if block ~ ~ ~ #minecraft:trapdoors[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.facing set value north
$execute if block ~ ~ ~ #minecraft:trapdoors[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.facing set value south
$execute if block ~ ~ ~ #minecraft:trapdoors[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.facing set value west
$execute if block ~ ~ ~ #minecraft:trapdoors[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.facing set value east

$execute if block ~ ~ ~ #minecraft:trapdoors[half=top] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.half set value top
$execute if block ~ ~ ~ #minecraft:trapdoors[half=bottom] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.half set value bottom

$execute if block ~ ~ ~ #minecraft:trapdoors[open=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.open set value "true"
$execute if block ~ ~ ~ #minecraft:trapdoors[open=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.open set value "false"

$execute if block ~ ~ ~ #minecraft:trapdoors[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.waterlogged set value "true"
$execute if block ~ ~ ~ #minecraft:trapdoors[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.waterlogged set value "false"


$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.facing


$execute if entity @s[scores={ts_trapdoor=1}] if block ~ ~ ~ #minecraft:trapdoors[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".trapdoors{recent_state_facing:"north"} \
    run return run function ts_stick:process/data_cycle/trapdoor with entity @s
$execute if entity @s[scores={ts_trapdoor=1}] if block ~ ~ ~ #minecraft:trapdoors[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".trapdoors{recent_state_facing:"south"} \
    run return run function ts_stick:process/data_cycle/trapdoor with entity @s
$execute if entity @s[scores={ts_trapdoor=1}] if block ~ ~ ~ #minecraft:trapdoors[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".trapdoors{recent_state_facing:"west"} \
    run return run function ts_stick:process/data_cycle/trapdoor with entity @s
$execute if entity @s[scores={ts_trapdoor=1}] if block ~ ~ ~ #minecraft:trapdoors[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".trapdoors{recent_state_facing:"east"} \
    run return run function ts_stick:process/data_cycle/trapdoor with entity @s

$execute if entity @s[scores={ts_trapdoor=2}] if block ~ ~ ~ #minecraft:trapdoors[half=top] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.half set value bottom
$execute if entity @s[scores={ts_trapdoor=2}] if block ~ ~ ~ #minecraft:trapdoors[half=bottom] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.half set value top

$execute if entity @s[scores={ts_trapdoor=3}] if block ~ ~ ~ #minecraft:trapdoors[open=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.open set value "false"
$execute if entity @s[scores={ts_trapdoor=3}] if block ~ ~ ~ #minecraft:trapdoors[open=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.open set value "true"

$execute if entity @s[scores={ts_trapdoor=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.facing set from storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.recent_state_facing

$function ts_stick:process/set_block/trapdoor with storage ts_stick:blockstatev4 players."$(UUID)".trapdoors