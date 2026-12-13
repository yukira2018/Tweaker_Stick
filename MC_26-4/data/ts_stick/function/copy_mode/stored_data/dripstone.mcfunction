execute unless score @s ts_dripstone matches 1.. run scoreboard players set @s ts_dripstone 1

#get_data
$execute if block ~ ~ ~ #ts_stick:cave_spikes[thickness=tip] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.thickness set value tip
$execute if block ~ ~ ~ #ts_stick:cave_spikes[thickness=tip_merge] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.thickness set value tip_merge
$execute if block ~ ~ ~ #ts_stick:cave_spikes[thickness=frustum] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.thickness set value frustum
$execute if block ~ ~ ~ #ts_stick:cave_spikes[thickness=middle] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.thickness set value middle
$execute if block ~ ~ ~ #ts_stick:cave_spikes[thickness=base] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.thickness set value base

$execute if block ~ ~ ~ #ts_stick:cave_spikes[vertical_direction=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.vertical_direction set value up
$execute if block ~ ~ ~ #ts_stick:cave_spikes[vertical_direction=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.vertical_direction set value down

$execute if block ~ ~ ~ #ts_stick:cave_spikes[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.waterlogged set value "false"
$execute if block ~ ~ ~ #ts_stick:cave_spikes[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.waterlogged set value "true"


$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".dripstone.recent_state run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".dripstone.thickness

#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_dripstone=1}] if block ~ ~ ~ #ts_stick:cave_spikes[thickness=tip] if data storage ts_stick:blockstatev4 players."$(UUID)".dripstone{recent_state:"tip"} run return run \
    function ts_stick:process/data_cycle/dripstone with entity @s
$execute if entity @s[scores={ts_dripstone=1}] if block ~ ~ ~ #ts_stick:cave_spikes[thickness=tip_merge] if data storage ts_stick:blockstatev4 players."$(UUID)".dripstone{recent_state:"tip_merge"} run return run \
    function ts_stick:process/data_cycle/dripstone with entity @s
$execute if entity @s[scores={ts_dripstone=1}] if block ~ ~ ~ #ts_stick:cave_spikes[thickness=frustum] if data storage ts_stick:blockstatev4 players."$(UUID)".dripstone{recent_state:"frustum"} run return run \
    function ts_stick:process/data_cycle/dripstone with entity @s
$execute if entity @s[scores={ts_dripstone=1}] if block ~ ~ ~ #ts_stick:cave_spikes[thickness=middle] if data storage ts_stick:blockstatev4 players."$(UUID)".dripstone{recent_state:"middle"} run return run \
    function ts_stick:process/data_cycle/dripstone with entity @s
$execute if entity @s[scores={ts_dripstone=1}] if block ~ ~ ~ #ts_stick:cave_spikes[thickness=base] if data storage ts_stick:blockstatev4 players."$(UUID)".dripstone{recent_state:"base"} run return run \
    function ts_stick:process/data_cycle/dripstone with entity @s

$execute if entity @s[scores={ts_dripstone=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.thickness set from storage ts_stick:blockstatev4 players."$(UUID)".dripstone.recent_state


$execute if entity @s[scores={ts_dripstone=2}] if block ~ ~ ~ #ts_stick:cave_spikes[vertical_direction=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.vertical_direction set value down
$execute if entity @s[scores={ts_dripstone=2}] if block ~ ~ ~ #ts_stick:cave_spikes[vertical_direction=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.vertical_direction set value up


$function ts_stick:process/set_block/dripstone with storage ts_stick:blockstatev4 players."$(UUID)".dripstone