#get_data
#tellraw @a "check"
function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/rotation with entity @s
function ts_stick:process/block_states/waterlogged with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".standing_sign.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".standing_sign.rotation set from storage ts_stick:pack_data players."$(UUID)".temp.rotation
$data modify storage ts_stick:pack_data players."$(UUID)".standing_sign.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".standing_sign.recent_state run data modify storage ts_stick:pack_data players."$(UUID)".standing_sign.recent_state set from storage ts_stick:pack_data players."$(UUID)".standing_sign.rotation

#check
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=0] if data storage ts_stick:pack_data players."$(UUID)".standing_sign{recent_state:0} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=1] if data storage ts_stick:pack_data players."$(UUID)".standing_sign{recent_state:1} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=2] if data storage ts_stick:pack_data players."$(UUID)".standing_sign{recent_state:2} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=3] if data storage ts_stick:pack_data players."$(UUID)".standing_sign{recent_state:3} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=4] if data storage ts_stick:pack_data players."$(UUID)".standing_sign{recent_state:4} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=5] if data storage ts_stick:pack_data players."$(UUID)".standing_sign{recent_state:5} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=6] if data storage ts_stick:pack_data players."$(UUID)".standing_sign{recent_state:6} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=7] if data storage ts_stick:pack_data players."$(UUID)".standing_sign{recent_state:7} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=8] if data storage ts_stick:pack_data players."$(UUID)".standing_sign{recent_state:8} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=9] if data storage ts_stick:pack_data players."$(UUID)".standing_sign{recent_state:9} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=10] if data storage ts_stick:pack_data players."$(UUID)".standing_sign{recent_state:10} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=11] if data storage ts_stick:pack_data players."$(UUID)".standing_sign{recent_state:11} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=12] if data storage ts_stick:pack_data players."$(UUID)".standing_sign{recent_state:12} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=13] if data storage ts_stick:pack_data players."$(UUID)".standing_sign{recent_state:13} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=14] if data storage ts_stick:pack_data players."$(UUID)".standing_sign{recent_state:14} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=15] if data storage ts_stick:pack_data players."$(UUID)".standing_sign{recent_state:15} run return run function ts_stick:process/data_cycle/standing_sign with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".standing_sign.rotation set from storage ts_stick:pack_data players."$(UUID)".standing_sign.recent_state

#tellraw @s "passcheck"

$function ts_stick:process/set_block/standing_sign with storage ts_stick:pack_data players."$(UUID)".standing_sign
