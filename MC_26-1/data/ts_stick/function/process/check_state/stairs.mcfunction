execute unless score @s ts_stairs matches 1.. run scoreboard players set @s ts_stairs 1

#get_data
function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/shape with entity @s
function ts_stick:process/block_states/half with entity @s
function ts_stick:process/block_states/waterlogged with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".stairs.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".stairs.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".stairs.shape set from storage ts_stick:pack_data players."$(UUID)".temp.shape
$data modify storage ts_stick:pack_data players."$(UUID)".stairs.half set from storage ts_stick:pack_data players."$(UUID)".temp.half
$data modify storage ts_stick:pack_data players."$(UUID)".stairs.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".stairs.recent_state_facing run data modify storage ts_stick:pack_data players."$(UUID)".stairs.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".stairs.facing
$execute unless data storage ts_stick:pack_data players."$(UUID)".stairs.recent_state_shape run data modify storage ts_stick:pack_data players."$(UUID)".stairs.recent_state_shape set from storage ts_stick:pack_data players."$(UUID)".stairs.shape


#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_stairs=1}] if block ~ ~ ~ #minecraft:stairs[facing=east] if data storage ts_stick:pack_data players."$(UUID)".stairs{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s
$execute if entity @s[scores={ts_stairs=1}] if block ~ ~ ~ #minecraft:stairs[facing=west] if data storage ts_stick:pack_data players."$(UUID)".stairs{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s
$execute if entity @s[scores={ts_stairs=1}] if block ~ ~ ~ #minecraft:stairs[facing=north] if data storage ts_stick:pack_data players."$(UUID)".stairs{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s
$execute if entity @s[scores={ts_stairs=1}] if block ~ ~ ~ #minecraft:stairs[facing=south] if data storage ts_stick:pack_data players."$(UUID)".stairs{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s

$execute if entity @s[scores={ts_stairs=2}] if block ~ ~ ~ #minecraft:stairs[shape=inner_left] if data storage ts_stick:pack_data players."$(UUID)".stairs{recent_state_shape:"inner_left"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s
$execute if entity @s[scores={ts_stairs=2}] if block ~ ~ ~ #minecraft:stairs[shape=inner_right] if data storage ts_stick:pack_data players."$(UUID)".stairs{recent_state_shape:"inner_right"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s
$execute if entity @s[scores={ts_stairs=2}] if block ~ ~ ~ #minecraft:stairs[shape=outer_left] if data storage ts_stick:pack_data players."$(UUID)".stairs{recent_state_shape:"outer_left"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s
$execute if entity @s[scores={ts_stairs=2}] if block ~ ~ ~ #minecraft:stairs[shape=outer_right] if data storage ts_stick:pack_data players."$(UUID)".stairs{recent_state_shape:"outer_right"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s
$execute if entity @s[scores={ts_stairs=2}] if block ~ ~ ~ #minecraft:stairs[shape=straight] if data storage ts_stick:pack_data players."$(UUID)".stairs{recent_state_shape:"straight"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s

$execute if entity @s[scores={ts_stairs=1}] run data modify storage ts_stick:pack_data players."$(UUID)".stairs.facing set from storage ts_stick:pack_data players."$(UUID)".stairs.recent_state_facing
$execute if entity @s[scores={ts_stairs=2}] run data modify storage ts_stick:pack_data players."$(UUID)".stairs.shape set from storage ts_stick:pack_data players."$(UUID)".stairs.recent_state_shape

$execute if entity @s[scores={ts_stairs=3}] if block ~ ~ ~ #minecraft:stairs[half=bottom] run data modify storage ts_stick:pack_data players."$(UUID)".stairs.half set value top
$execute if entity @s[scores={ts_stairs=3}] if block ~ ~ ~ #minecraft:stairs[half=top] run data modify storage ts_stick:pack_data players."$(UUID)".stairs.half set value bottom


$function ts_stick:process/set_block/stairs with storage ts_stick:pack_data players."$(UUID)".stairs