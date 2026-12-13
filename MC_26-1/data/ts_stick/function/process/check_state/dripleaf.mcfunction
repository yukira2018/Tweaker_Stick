execute unless score @s ts_dripleaf matches 1.. run scoreboard players set @s ts_dripleaf 1

#get_data
function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/tilt with entity @s
function ts_stick:process/block_states/waterlogged with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".dripleaf.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".dripleaf.tilt set from storage ts_stick:pack_data players."$(UUID)".temp.tilt
$data modify storage ts_stick:pack_data players."$(UUID)".dripleaf.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".dripleaf.recent_state_facing run data modify storage ts_stick:pack_data players."$(UUID)".dripleaf.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".dripleaf.facing
$execute unless data storage ts_stick:pack_data players."$(UUID)".dripleaf.recent_state_tilt run data modify storage ts_stick:pack_data players."$(UUID)".dripleaf.recent_state_tilt set from storage ts_stick:pack_data players."$(UUID)".dripleaf.tilt

#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_dripleaf=1}] if block ~ ~ ~ minecraft:big_dripleaf[facing=north] if data storage ts_stick:pack_data players."$(UUID)".dripleaf{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/dripleaf with entity @s
$execute if entity @s[scores={ts_dripleaf=1}] if block ~ ~ ~ minecraft:big_dripleaf[facing=south] if data storage ts_stick:pack_data players."$(UUID)".dripleaf{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/dripleaf with entity @s
$execute if entity @s[scores={ts_dripleaf=1}] if block ~ ~ ~ minecraft:big_dripleaf[facing=west] if data storage ts_stick:pack_data players."$(UUID)".dripleaf{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/dripleaf with entity @s
$execute if entity @s[scores={ts_dripleaf=1}] if block ~ ~ ~ minecraft:big_dripleaf[facing=east] if data storage ts_stick:pack_data players."$(UUID)".dripleaf{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/dripleaf with entity @s

$execute if entity @s[scores={ts_dripleaf=2}] if block ~ ~ ~ minecraft:big_dripleaf[tilt=none] if data storage ts_stick:pack_data players."$(UUID)".dripleaf{recent_state_tilt:"none"} run return run \
    function ts_stick:process/data_cycle/dripleaf with entity @s
$execute if entity @s[scores={ts_dripleaf=2}] if block ~ ~ ~ minecraft:big_dripleaf[tilt=unstable] if data storage ts_stick:pack_data players."$(UUID)".dripleaf{recent_state_tilt:"unstable"} run return run \
    function ts_stick:process/data_cycle/dripleaf with entity @s
$execute if entity @s[scores={ts_dripleaf=2}] if block ~ ~ ~ minecraft:big_dripleaf[tilt=partial] if data storage ts_stick:pack_data players."$(UUID)".dripleaf{recent_state_tilt:"partial"} run return run \
    function ts_stick:process/data_cycle/dripleaf with entity @s
$execute if entity @s[scores={ts_dripleaf=2}] if block ~ ~ ~ minecraft:big_dripleaf[tilt=full] if data storage ts_stick:pack_data players."$(UUID)".dripleaf{recent_state_tilt:"full"} run return run \
    function ts_stick:process/data_cycle/dripleaf with entity @s

$execute if entity @s[scores={ts_dripleaf=1}] run data modify storage ts_stick:pack_data players."$(UUID)".dripleaf.facing set from storage ts_stick:pack_data players."$(UUID)".dripleaf.recent_state_facing
$execute if entity @s[scores={ts_dripleaf=2}] run data modify storage ts_stick:pack_data players."$(UUID)".dripleaf.tilt set from storage ts_stick:pack_data players."$(UUID)".dripleaf.recent_state_tilt


$function ts_stick:process/set_block/dripleaf with storage ts_stick:pack_data players."$(UUID)".dripleaf