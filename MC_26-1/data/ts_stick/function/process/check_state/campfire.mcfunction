execute unless score @s ts_campfire matches 1.. run scoreboard players set @s ts_campfire 1

function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/lit with entity @s
function ts_stick:process/block_states/signal_fire with entity @s
function ts_stick:process/block_states/waterlogged with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".campfire.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".campfire.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".campfire.lit set from storage ts_stick:pack_data players."$(UUID)".temp.lit
$data modify storage ts_stick:pack_data players."$(UUID)".campfire.signal_fire set from storage ts_stick:pack_data players."$(UUID)".temp.signal_fire
$data modify storage ts_stick:pack_data players."$(UUID)".campfire.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".campfire.recent_state_facing run \
    data modify storage ts_stick:pack_data players."$(UUID)".campfire.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".campfire.facing


$execute if score @s ts_campfire matches 1 if block ~ ~ ~ #minecraft:campfires[facing=north] if data storage ts_stick:pack_data players."$(UUID)".campfire{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/campfire with entity @s
$execute if score @s ts_campfire matches 1 if block ~ ~ ~ #minecraft:campfires[facing=east] if data storage ts_stick:pack_data players."$(UUID)".campfire{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/campfire with entity @s
$execute if score @s ts_campfire matches 1 if block ~ ~ ~ #minecraft:campfires[facing=west] if data storage ts_stick:pack_data players."$(UUID)".campfire{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/campfire with entity @s
$execute if score @s ts_campfire matches 1 if block ~ ~ ~ #minecraft:campfires[facing=south] if data storage ts_stick:pack_data players."$(UUID)".campfire{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/campfire with entity @s

$execute if score @s ts_campfire matches 1 run data modify storage ts_stick:pack_data players."$(UUID)".campfire.facing set from storage ts_stick:pack_data players."$(UUID)".campfire.recent_state_facing

$execute if score @s ts_campfire matches 2 if block ~ ~ ~ #minecraft:campfires[lit=true] run data modify storage ts_stick:pack_data players."$(UUID)".campfire.lit set value "false"
$execute if score @s ts_campfire matches 2 if block ~ ~ ~ #minecraft:campfires[lit=false] run data modify storage ts_stick:pack_data players."$(UUID)".campfire.lit set value "true"

$execute if score @s ts_campfire matches 3 if block ~ ~ ~ #minecraft:campfires[signal_fire=true] run data modify storage ts_stick:pack_data players."$(UUID)".campfire.signal_fire set value "false"
$execute if score @s ts_campfire matches 3 if block ~ ~ ~ #minecraft:campfires[signal_fire=false] run data modify storage ts_stick:pack_data players."$(UUID)".campfire.signal_fire set value "true"


$function ts_stick:process/set_block/campfire with storage ts_stick:pack_data players."$(UUID)".campfire

