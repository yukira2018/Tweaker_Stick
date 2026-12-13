execute unless score @s ts_piston matches 1.. run scoreboard players set @s ts_piston 1

function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/extended with entity @s
function ts_stick:process/block_states/facing with entity @s


$data modify storage ts_stick:pack_data players."$(UUID)".piston.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".piston.extended set from storage ts_stick:pack_data players."$(UUID)".temp.extended
$data modify storage ts_stick:pack_data players."$(UUID)".piston.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".piston.recent_state_facing run \
    data modify storage ts_stick:pack_data players."$(UUID)".piston.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".piston.facing

$execute if score @s ts_piston matches 1 if block ~ ~ ~ #ts_stick:piston[extended=true] run data modify storage ts_stick:pack_data players."$(UUID)".piston.extended set value "false"
$execute if score @s ts_piston matches 1 if block ~ ~ ~ #ts_stick:piston[extended=false] run data modify storage ts_stick:pack_data players."$(UUID)".piston.extended set value "true"


$execute if score @s ts_piston matches 2 if block ~ ~ ~ #ts_stick:piston[facing=up] if data storage ts_stick:pack_data players."$(UUID)".piston{recent_state_facing:"up"} run return run \
    function ts_stick:process/data_cycle/piston with entity @s
$execute if score @s ts_piston matches 2 if block ~ ~ ~ #ts_stick:piston[facing=down] if data storage ts_stick:pack_data players."$(UUID)".piston{recent_state_facing:"down"} run return run \
    function ts_stick:process/data_cycle/piston with entity @s
$execute if score @s ts_piston matches 2 if block ~ ~ ~ #ts_stick:piston[facing=north] if data storage ts_stick:pack_data players."$(UUID)".piston{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/piston with entity @s
$execute if score @s ts_piston matches 2 if block ~ ~ ~ #ts_stick:piston[facing=east] if data storage ts_stick:pack_data players."$(UUID)".piston{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/piston with entity @s
$execute if score @s ts_piston matches 2 if block ~ ~ ~ #ts_stick:piston[facing=west] if data storage ts_stick:pack_data players."$(UUID)".piston{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/piston with entity @s
$execute if score @s ts_piston matches 2 if block ~ ~ ~ #ts_stick:piston[facing=south] if data storage ts_stick:pack_data players."$(UUID)".piston{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/piston with entity @s


$execute if score @s ts_piston matches 2 run data modify storage ts_stick:pack_data players."$(UUID)".piston.facing set from storage ts_stick:pack_data players."$(UUID)".piston.recent_state_facing

$function ts_stick:process/set_block/piston with storage ts_stick:pack_data players."$(UUID)".piston