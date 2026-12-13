execute unless score @s ts_dripstone matches 1.. run scoreboard players set @s ts_dripstone 1

#get_data
function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/thickness with entity @s
function ts_stick:process/block_states/vertical_direction with entity @s
function ts_stick:process/block_states/waterlogged with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".dripstone.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".dripstone.thickness set from storage ts_stick:pack_data players."$(UUID)".temp.thickness
$data modify storage ts_stick:pack_data players."$(UUID)".dripstone.vertical_direction set from storage ts_stick:pack_data players."$(UUID)".temp.vertical_direction
$data modify storage ts_stick:pack_data players."$(UUID)".dripstone.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".dripstone.recent_state run data modify storage ts_stick:pack_data players."$(UUID)".dripstone.recent_state set from storage ts_stick:pack_data players."$(UUID)".dripstone.thickness

#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_dripstone=1}] if block ~ ~ ~ #ts_stick:cave_spikes[thickness=tip] if data storage ts_stick:pack_data players."$(UUID)".dripstone{recent_state:"tip"} run return run \
    function ts_stick:process/data_cycle/dripstone with entity @s
$execute if entity @s[scores={ts_dripstone=1}] if block ~ ~ ~ #ts_stick:cave_spikes[thickness=tip_merge] if data storage ts_stick:pack_data players."$(UUID)".dripstone{recent_state:"tip_merge"} run return run \
    function ts_stick:process/data_cycle/dripstone with entity @s
$execute if entity @s[scores={ts_dripstone=1}] if block ~ ~ ~ #ts_stick:cave_spikes[thickness=frustum] if data storage ts_stick:pack_data players."$(UUID)".dripstone{recent_state:"frustum"} run return run \
    function ts_stick:process/data_cycle/dripstone with entity @s
$execute if entity @s[scores={ts_dripstone=1}] if block ~ ~ ~ #ts_stick:cave_spikes[thickness=middle] if data storage ts_stick:pack_data players."$(UUID)".dripstone{recent_state:"middle"} run return run \
    function ts_stick:process/data_cycle/dripstone with entity @s
$execute if entity @s[scores={ts_dripstone=1}] if block ~ ~ ~ #ts_stick:cave_spikes[thickness=base] if data storage ts_stick:pack_data players."$(UUID)".dripstone{recent_state:"base"} run return run \
    function ts_stick:process/data_cycle/dripstone with entity @s

$execute if entity @s[scores={ts_dripstone=1}] run data modify storage ts_stick:pack_data players."$(UUID)".dripstone.thickness set from storage ts_stick:pack_data players."$(UUID)".dripstone.recent_state


$execute if entity @s[scores={ts_dripstone=2}] if block ~ ~ ~ #ts_stick:cave_spikes[vertical_direction=up] run data modify storage ts_stick:pack_data players."$(UUID)".dripstone.vertical_direction set value down
$execute if entity @s[scores={ts_dripstone=2}] if block ~ ~ ~ #ts_stick:cave_spikes[vertical_direction=down] run data modify storage ts_stick:pack_data players."$(UUID)".dripstone.vertical_direction set value up


$function ts_stick:process/set_block/dripstone with storage ts_stick:pack_data players."$(UUID)".dripstone