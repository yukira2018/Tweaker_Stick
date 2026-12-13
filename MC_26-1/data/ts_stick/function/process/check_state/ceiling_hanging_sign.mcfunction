execute unless score @s ts_ceiling_signs matches 1.. run scoreboard players set @s ts_ceiling_signs 1

#get_data
function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/attached with entity @s
function ts_stick:process/block_states/rotation with entity @s
function ts_stick:process/block_states/waterlogged with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs.attached set from storage ts_stick:pack_data players."$(UUID)".temp.attached
$data modify storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs.rotation set from storage ts_stick:pack_data players."$(UUID)".temp.rotation
$data modify storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs.recent_state_rotation run \
    data modify storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs.recent_state_rotation set from storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs.rotation

$execute unless data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs.recent_state_attached run \
    data modify storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs.recent_state_attached set from storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs.attached

$execute if entity @s[scores={ts_ceiling_signs=1}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[attached=true] run \
        data modify storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs.attached set value "false"

$execute if entity @s[scores={ts_ceiling_signs=1}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[attached=false] run \
        data modify storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs.attached set value "true"

$execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=0] \
    if data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs{recent_state_rotation:0} run return run \
        function ts_stick:process/data_cycle/ceiling_hanging_sign with entity @s

$execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=1] \
    if data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs{recent_state_rotation:1} run return run \
        function ts_stick:process/data_cycle/ceiling_hanging_sign with entity @s

$execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=2] \
    if data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs{recent_state_rotation:2} run return run \
        function ts_stick:process/data_cycle/ceiling_hanging_sign with entity @s

$execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=3] \
    if data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs{recent_state_rotation:3} run return run \
        function ts_stick:process/data_cycle/ceiling_hanging_sign with entity @s

$execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=4] \
    if data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs{recent_state_rotation:4} run return run \
        function ts_stick:process/data_cycle/ceiling_hanging_sign with entity @s
$execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=5] \
    if data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs{recent_state_rotation:5} run return run \
        function ts_stick:process/data_cycle/ceiling_hanging_sign with entity @s
$execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=6] \
    if data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs{recent_state_rotation:6} run return run \
        function ts_stick:process/data_cycle/ceiling_hanging_sign with entity @s
$execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=7] \
    if data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs{recent_state_rotation:7} run return run \
        function ts_stick:process/data_cycle/ceiling_hanging_sign with entity @s
$execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=8] \
    if data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs{recent_state_rotation:8} run return run \
        function ts_stick:process/data_cycle/ceiling_hanging_sign with entity @s
$execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=9] \
    if data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs{recent_state_rotation:9} run return run \
        function ts_stick:process/data_cycle/ceiling_hanging_sign with entity @s
$execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=10] \
    if data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs{recent_state_rotation:10} run return run \
        function ts_stick:process/data_cycle/ceiling_hanging_sign with entity @s
$execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=11] \
    if data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs{recent_state_rotation:11} run return run \
        function ts_stick:process/data_cycle/ceiling_hanging_sign with entity @s
$execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=12] \
    if data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs{recent_state_rotation:12} run return run \
        function ts_stick:process/data_cycle/ceiling_hanging_sign with entity @s
$execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=13] \
    if data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs{recent_state_rotation:13} run return run \
        function ts_stick:process/data_cycle/ceiling_hanging_sign with entity @s
$execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=14] \
    if data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs{recent_state_rotation:14} run return run \
        function ts_stick:process/data_cycle/ceiling_hanging_sign with entity @s
$execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=15] \
    if data storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs{recent_state_rotation:15} run return run \
        function ts_stick:process/data_cycle/ceiling_hanging_sign with entity @s

$execute if entity @s[scores={ts_ceiling_signs=2}] run data modify storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs.rotation set from storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs.recent_state_rotation

$function ts_stick:process/set_block/ceiling_hanging_sign with storage ts_stick:pack_data players."$(UUID)".ceiling_hanging_signs