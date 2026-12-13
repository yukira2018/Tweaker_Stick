execute unless score @s ts_icicle matches 1.. run scoreboard players set @s ts_icicle 1

#get_data
function ts_stick:process/block_states/attached with entity @s
function ts_stick:process/block_states/thickness with entity @s
function ts_stick:process/block_states/vertical_direction with entity @s
function ts_stick:process/block_states/waterlogged with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".icicle.thickness set from storage ts_stick:pack_data players."$(UUID)".temp.thickness
$data modify storage ts_stick:pack_data players."$(UUID)".icicle.vertical_direction set from storage ts_stick:pack_data players."$(UUID)".temp.vertical_direction
$data modify storage ts_stick:pack_data players."$(UUID)".icicle.attached set from storage ts_stick:pack_data players."$(UUID)".temp.attached
$data modify storage ts_stick:pack_data players."$(UUID)".icicle.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged


$execute unless data storage ts_stick:pack_data players."$(UUID)".icicle.recent_state run data modify storage ts_stick:pack_data players."$(UUID)".icicle.recent_state set from storage ts_stick:pack_data players."$(UUID)".icicle.thickness

#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if score @s ts_icicle matches 1 if block ~ ~ ~ minecraft:icicle[thickness=tip] if data storage ts_stick:pack_data players."$(UUID)".icicle{recent_state:"tip"} run return run \
    function ts_stick:process/data_cycle/icicle with entity @s
$execute if score @s ts_icicle matches 1 if block ~ ~ ~ minecraft:icicle[thickness=tip_merge] if data storage ts_stick:pack_data players."$(UUID)".icicle{recent_state:"tip_merge"} run return run \
    function ts_stick:process/data_cycle/icicle with entity @s
$execute if score @s ts_icicle matches 1 if block ~ ~ ~ minecraft:icicle[thickness=frustum] if data storage ts_stick:pack_data players."$(UUID)".icicle{recent_state:"frustum"} run return run \
    function ts_stick:process/data_cycle/icicle with entity @s
$execute if score @s ts_icicle matches 1 if block ~ ~ ~ minecraft:icicle[thickness=middle] if data storage ts_stick:pack_data players."$(UUID)".icicle{recent_state:"middle"} run return run \
    function ts_stick:process/data_cycle/icicle with entity @s
$execute if score @s ts_icicle matches 1 if block ~ ~ ~ minecraft:icicle[thickness=base] if data storage ts_stick:pack_data players."$(UUID)".icicle{recent_state:"base"} run return run \
    function ts_stick:process/data_cycle/icicle with entity @s

$execute if score @s ts_icicle matches 1 run data modify storage ts_stick:pack_data players."$(UUID)".icicle.thickness set from storage ts_stick:pack_data players."$(UUID)".icicle.recent_state


$execute if score @s ts_icicle matches 2 if block ~ ~ ~ minecraft:icicle[vertical_direction=up] run data modify storage ts_stick:pack_data players."$(UUID)".icicle.vertical_direction set value down
$execute if score @s ts_icicle matches 2 if block ~ ~ ~ minecraft:icicle[vertical_direction=down] run data modify storage ts_stick:pack_data players."$(UUID)".icicle.vertical_direction set value up

$execute if score @s ts_icicle matches 3 if block ~ ~ ~ minecraft:icicle[attached=true] run data modify storage ts_stick:pack_data players."$(UUID)".icicle.attached set value "false"
$execute if score @s ts_icicle matches 3 if block ~ ~ ~ minecraft:icicle[attached=false] run data modify storage ts_stick:pack_data players."$(UUID)".icicle.attached set value "true"




$function ts_stick:process/set_block/icicle with storage ts_stick:pack_data players."$(UUID)".icicle