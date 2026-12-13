execute unless score @s ts_pale_moss_carpet matches 1.. run scoreboard players set @s ts_pale_moss_carpet 1

function ts_stick:process/block_states/bottom with entity @s
function ts_stick:process/block_states/east with entity @s
function ts_stick:process/block_states/west with entity @s
function ts_stick:process/block_states/north with entity @s
function ts_stick:process/block_states/south with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.bottom set from storage ts_stick:pack_data players."$(UUID)".temp.bottom
$data modify storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.east set from storage ts_stick:pack_data players."$(UUID)".temp.east
$data modify storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.west set from storage ts_stick:pack_data players."$(UUID)".temp.west
$data modify storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.north set from storage ts_stick:pack_data players."$(UUID)".temp.north
$data modify storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.south set from storage ts_stick:pack_data players."$(UUID)".temp.south

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.recent_state_east run \
    data modify storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.recent_state_east set from storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.east

$execute unless data storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.recent_state_north run \
    data modify storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.recent_state_north set from storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.north

$execute unless data storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.recent_state_south run \
    data modify storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.recent_state_south set from storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.south

$execute unless data storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.recent_state_west run \
    data modify storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.recent_state_west set from storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.west

$execute if score @s ts_pale_moss_carpet matches 1 if block ~ ~ ~ minecraft:pale_moss_carpet[bottom=true] run \
    data modify storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.bottom set value "false"
$execute if score @s ts_pale_moss_carpet matches 1 if block ~ ~ ~ minecraft:pale_moss_carpet[bottom=false] run \
    data modify storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.bottom set value "true"

$execute if score @s ts_pale_moss_carpet matches 2 if block ~ ~ ~ minecraft:pale_moss_carpet[east=none] if data storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet{recent_state_east:"none"} \
    run return run function ts_stick:process/data_cycle/pale_carpet with entity @s
$execute if score @s ts_pale_moss_carpet matches 2 if block ~ ~ ~ minecraft:pale_moss_carpet[east=low] if data storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet{recent_state_east:"low"} \
    run return run function ts_stick:process/data_cycle/pale_carpet with entity @s
$execute if score @s ts_pale_moss_carpet matches 2 if block ~ ~ ~ minecraft:pale_moss_carpet[east=tall] if data storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet{recent_state_east:"tall"} \
    run return run function ts_stick:process/data_cycle/pale_carpet with entity @s

$execute if score @s ts_pale_moss_carpet matches 3 if block ~ ~ ~ minecraft:pale_moss_carpet[north=none] if data storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet{recent_state_north:"none"} \
    run return run function ts_stick:process/data_cycle/pale_carpet with entity @s
$execute if score @s ts_pale_moss_carpet matches 3 if block ~ ~ ~ minecraft:pale_moss_carpet[north=low] if data storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet{recent_state_north:"low"} \
    run return run function ts_stick:process/data_cycle/pale_carpet with entity @s
$execute if score @s ts_pale_moss_carpet matches 3 if block ~ ~ ~ minecraft:pale_moss_carpet[north=tall] if data storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet{recent_state_north:"tall"} \
    run return run function ts_stick:process/data_cycle/pale_carpet with entity @s

$execute if score @s ts_pale_moss_carpet matches 4 if block ~ ~ ~ minecraft:pale_moss_carpet[south=none] if data storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet{recent_state_south:"none"} \
    run return run function ts_stick:process/data_cycle/pale_carpet with entity @s
$execute if score @s ts_pale_moss_carpet matches 4 if block ~ ~ ~ minecraft:pale_moss_carpet[south=low] if data storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet{recent_state_south:"low"} \
    run return run function ts_stick:process/data_cycle/pale_carpet with entity @s
$execute if score @s ts_pale_moss_carpet matches 4 if block ~ ~ ~ minecraft:pale_moss_carpet[south=tall] if data storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet{recent_state_south:"tall"} \
    run return run function ts_stick:process/data_cycle/pale_carpet with entity @s

$execute if score @s ts_pale_moss_carpet matches 5 if block ~ ~ ~ minecraft:pale_moss_carpet[west=none] if data storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet{recent_state_west:"none"} \
    run return run function ts_stick:process/data_cycle/pale_carpet with entity @s
$execute if score @s ts_pale_moss_carpet matches 5 if block ~ ~ ~ minecraft:pale_moss_carpet[west=low] if data storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet{recent_state_west:"low"} \
    run return run function ts_stick:process/data_cycle/pale_carpet with entity @s
$execute if score @s ts_pale_moss_carpet matches 5 if block ~ ~ ~ minecraft:pale_moss_carpet[west=tall] if data storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet{recent_state_west:"tall"} \
    run return run function ts_stick:process/data_cycle/pale_carpet with entity @s

$execute if score @s ts_pale_moss_carpet matches 2 run \
    data modify storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.east set from storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.recent_state_east
$execute if score @s ts_pale_moss_carpet matches 3 run \
    data modify storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.north set from storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.recent_state_north
$execute if score @s ts_pale_moss_carpet matches 4 run \
    data modify storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.south set from storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.recent_state_south
$execute if score @s ts_pale_moss_carpet matches 5 run \
    data modify storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.west set from storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet.recent_state_west

$function ts_stick:process/set_block/pale_carpet with storage ts_stick:pack_data players."$(UUID)".pale_moss_carpet