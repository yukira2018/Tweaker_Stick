execute unless score @s ts_dripleaf matches 1.. run scoreboard players set @s ts_dripleaf 1

#get_data
$execute if block ~ ~ ~ minecraft:big_dripleaf[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.facing set value north
$execute if block ~ ~ ~ minecraft:big_dripleaf[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.facing set value south
$execute if block ~ ~ ~ minecraft:big_dripleaf[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.facing set value west
$execute if block ~ ~ ~ minecraft:big_dripleaf[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.facing set value east

$execute if block ~ ~ ~ minecraft:big_dripleaf[tilt=none] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.tilt set value none
$execute if block ~ ~ ~ minecraft:big_dripleaf[tilt=unstable] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.tilt set value unstable
$execute if block ~ ~ ~ minecraft:big_dripleaf[tilt=partial] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.tilt set value partial
$execute if block ~ ~ ~ minecraft:big_dripleaf[tilt=full] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.tilt set value full

$execute if block ~ ~ ~ minecraft:big_dripleaf[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.waterlogged set value "false"
$execute if block ~ ~ ~ minecraft:big_dripleaf[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.waterlogged set value "true"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.recent_state_facing run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.facing
$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.recent_state_tilt run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.recent_state_tilt set from storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.tilt

#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_dripleaf=1}] if block ~ ~ ~ minecraft:big_dripleaf[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".dripleaf{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/dripleaf with entity @s
$execute if entity @s[scores={ts_dripleaf=1}] if block ~ ~ ~ minecraft:big_dripleaf[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".dripleaf{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/dripleaf with entity @s
$execute if entity @s[scores={ts_dripleaf=1}] if block ~ ~ ~ minecraft:big_dripleaf[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".dripleaf{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/dripleaf with entity @s
$execute if entity @s[scores={ts_dripleaf=1}] if block ~ ~ ~ minecraft:big_dripleaf[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".dripleaf{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/dripleaf with entity @s

$execute if entity @s[scores={ts_dripleaf=2}] if block ~ ~ ~ minecraft:big_dripleaf[tilt=none] if data storage ts_stick:blockstatev4 players."$(UUID)".dripleaf{recent_state_tilt:"none"} run return run \
    function ts_stick:process/data_cycle/dripleaf with entity @s
$execute if entity @s[scores={ts_dripleaf=2}] if block ~ ~ ~ minecraft:big_dripleaf[tilt=unstable] if data storage ts_stick:blockstatev4 players."$(UUID)".dripleaf{recent_state_tilt:"unstable"} run return run \
    function ts_stick:process/data_cycle/dripleaf with entity @s
$execute if entity @s[scores={ts_dripleaf=2}] if block ~ ~ ~ minecraft:big_dripleaf[tilt=partial] if data storage ts_stick:blockstatev4 players."$(UUID)".dripleaf{recent_state_tilt:"partial"} run return run \
    function ts_stick:process/data_cycle/dripleaf with entity @s
$execute if entity @s[scores={ts_dripleaf=2}] if block ~ ~ ~ minecraft:big_dripleaf[tilt=full] if data storage ts_stick:blockstatev4 players."$(UUID)".dripleaf{recent_state_tilt:"full"} run return run \
    function ts_stick:process/data_cycle/dripleaf with entity @s

$execute if entity @s[scores={ts_dripleaf=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.facing set from storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.recent_state_facing
$execute if entity @s[scores={ts_dripleaf=2}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.tilt set from storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.recent_state_tilt


$function ts_stick:process/set_block/dripleaf with storage ts_stick:blockstatev4 players."$(UUID)".dripleaf