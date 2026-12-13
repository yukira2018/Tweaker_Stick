execute unless score @s ts_trapdoor matches 1.. run scoreboard players set @s ts_trapdoor 1

function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/open with entity @s
function ts_stick:process/block_states/waterlogged with entity @s
function ts_stick:process/block_states/powered with entity @s
function ts_stick:process/block_states/half with entity @s



$data modify storage ts_stick:pack_data players."$(UUID)".trapdoors.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".trapdoors.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".trapdoors.open set from storage ts_stick:pack_data players."$(UUID)".temp.open
$data modify storage ts_stick:pack_data players."$(UUID)".trapdoors.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged
$data modify storage ts_stick:pack_data players."$(UUID)".trapdoors.powered set from storage ts_stick:pack_data players."$(UUID)".temp.powered
$data modify storage ts_stick:pack_data players."$(UUID)".trapdoors.half set from storage ts_stick:pack_data players."$(UUID)".temp.half


#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".trapdoors.recent_state_facing run \
    data modify storage ts_stick:pack_data players."$(UUID)".trapdoors.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".trapdoors.facing


$execute if entity @s[scores={ts_trapdoor=1}] if block ~ ~ ~ #minecraft:trapdoors[facing=north] if data storage ts_stick:pack_data players."$(UUID)".trapdoors{recent_state_facing:"north"} \
    run return run function ts_stick:process/data_cycle/trapdoor with entity @s
$execute if entity @s[scores={ts_trapdoor=1}] if block ~ ~ ~ #minecraft:trapdoors[facing=south] if data storage ts_stick:pack_data players."$(UUID)".trapdoors{recent_state_facing:"south"} \
    run return run function ts_stick:process/data_cycle/trapdoor with entity @s
$execute if entity @s[scores={ts_trapdoor=1}] if block ~ ~ ~ #minecraft:trapdoors[facing=west] if data storage ts_stick:pack_data players."$(UUID)".trapdoors{recent_state_facing:"west"} \
    run return run function ts_stick:process/data_cycle/trapdoor with entity @s
$execute if entity @s[scores={ts_trapdoor=1}] if block ~ ~ ~ #minecraft:trapdoors[facing=east] if data storage ts_stick:pack_data players."$(UUID)".trapdoors{recent_state_facing:"east"} \
    run return run function ts_stick:process/data_cycle/trapdoor with entity @s

$execute if entity @s[scores={ts_trapdoor=2}] if block ~ ~ ~ #minecraft:trapdoors[half=top] run data modify storage ts_stick:pack_data players."$(UUID)".trapdoors.half set value bottom
$execute if entity @s[scores={ts_trapdoor=2}] if block ~ ~ ~ #minecraft:trapdoors[half=bottom] run data modify storage ts_stick:pack_data players."$(UUID)".trapdoors.half set value top

$execute if entity @s[scores={ts_trapdoor=3}] if block ~ ~ ~ #minecraft:trapdoors[open=true] run data modify storage ts_stick:pack_data players."$(UUID)".trapdoors.open set value "false"
$execute if entity @s[scores={ts_trapdoor=3}] if block ~ ~ ~ #minecraft:trapdoors[open=false] run data modify storage ts_stick:pack_data players."$(UUID)".trapdoors.open set value "true"

$execute if entity @s[scores={ts_trapdoor=1}] run data modify storage ts_stick:pack_data players."$(UUID)".trapdoors.facing set from storage ts_stick:pack_data players."$(UUID)".trapdoors.recent_state_facing

$function ts_stick:process/set_block/trapdoor with storage ts_stick:pack_data players."$(UUID)".trapdoors