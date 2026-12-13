execute unless score @s ts_crafter matches 1.. run scoreboard players set @s ts_crafter 1

#get_data
function ts_stick:process/block_states/crafting with entity @s
function ts_stick:process/block_states/orientation with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".crafter.crafting set from storage ts_stick:pack_data players."$(UUID)".temp.crafting
$data modify storage ts_stick:pack_data players."$(UUID)".crafter.orientation set from storage ts_stick:pack_data players."$(UUID)".temp.orientation

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".crafter.recent_state run data modify storage ts_stick:pack_data players."$(UUID)".crafter.recent_state set from storage ts_stick:pack_data players."$(UUID)".crafter.orientation

#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=north_up] if data storage ts_stick:pack_data players."$(UUID)".crafter{recent_state:"north_up"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=south_up] if data storage ts_stick:pack_data players."$(UUID)".crafter{recent_state:"south_up"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=east_up] if data storage ts_stick:pack_data players."$(UUID)".crafter{recent_state:"east_up"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=west_up] if data storage ts_stick:pack_data players."$(UUID)".crafter{recent_state:"west_up"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=up_west] if data storage ts_stick:pack_data players."$(UUID)".crafter{recent_state:"up_west"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=up_south] if data storage ts_stick:pack_data players."$(UUID)".crafter{recent_state:"up_south"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=up_north] if data storage ts_stick:pack_data players."$(UUID)".crafter{recent_state:"up_north"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=up_east] if data storage ts_stick:pack_data players."$(UUID)".crafter{recent_state:"up_east"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=down_west] if data storage ts_stick:pack_data players."$(UUID)".crafter{recent_state:"down_west"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=down_south] if data storage ts_stick:pack_data players."$(UUID)".crafter{recent_state:"down_south"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=down_north] if data storage ts_stick:pack_data players."$(UUID)".crafter{recent_state:"down_north"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=down_east] if data storage ts_stick:pack_data players."$(UUID)".crafter{recent_state:"down_east"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
    
$execute if entity @s[scores={ts_crafter=1}] run data modify storage ts_stick:pack_data players."$(UUID)".crafter.orientation set from storage ts_stick:pack_data players."$(UUID)".crafter.recent_state

$execute if entity @s[scores={ts_crafter=2}] if block ~ ~ ~ minecraft:crafter[crafting=false] run data modify storage ts_stick:pack_data players."$(UUID)".crafter.crafting set value "true"
$execute if entity @s[scores={ts_crafter=2}] if block ~ ~ ~ minecraft:crafter[crafting=true] run data modify storage ts_stick:pack_data players."$(UUID)".crafter.crafting set value "false"

$function ts_stick:process/set_block/crafter with storage ts_stick:pack_data players."$(UUID)".crafter
