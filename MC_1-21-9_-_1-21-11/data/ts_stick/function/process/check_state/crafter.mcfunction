execute unless score @s ts_crafter matches 1.. run scoreboard players set @s ts_crafter 1

#get_data
$execute if block ~ ~ ~ minecraft:crafter[crafting=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.crafting set value "false"
$execute if block ~ ~ ~ minecraft:crafter[crafting=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.crafting set value "true"

$execute if block ~ ~ ~ minecraft:crafter[orientation=south_up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value south_up
$execute if block ~ ~ ~ minecraft:crafter[orientation=north_up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value north_up
$execute if block ~ ~ ~ minecraft:crafter[orientation=east_up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value east_up
$execute if block ~ ~ ~ minecraft:crafter[orientation=west_up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value west_up
$execute if block ~ ~ ~ minecraft:crafter[orientation=up_west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value up_west
$execute if block ~ ~ ~ minecraft:crafter[orientation=up_south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value up_south
$execute if block ~ ~ ~ minecraft:crafter[orientation=up_north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value up_north
$execute if block ~ ~ ~ minecraft:crafter[orientation=up_east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value up_east
$execute if block ~ ~ ~ minecraft:crafter[orientation=down_west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value down_south
$execute if block ~ ~ ~ minecraft:crafter[orientation=down_south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value down_south
$execute if block ~ ~ ~ minecraft:crafter[orientation=down_north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value down_north
$execute if block ~ ~ ~ minecraft:crafter[orientation=down_east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value down_east

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".crafter.recent_state run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation

#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=north_up] if data storage ts_stick:blockstatev4 players."$(UUID)".crafter{recent_state:"north_up"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=south_up] if data storage ts_stick:blockstatev4 players."$(UUID)".crafter{recent_state:"south_up"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=east_up] if data storage ts_stick:blockstatev4 players."$(UUID)".crafter{recent_state:"east_up"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=west_up] if data storage ts_stick:blockstatev4 players."$(UUID)".crafter{recent_state:"west_up"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=up_west] if data storage ts_stick:blockstatev4 players."$(UUID)".crafter{recent_state:"up_west"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=up_south] if data storage ts_stick:blockstatev4 players."$(UUID)".crafter{recent_state:"up_south"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=up_north] if data storage ts_stick:blockstatev4 players."$(UUID)".crafter{recent_state:"up_north"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=up_east] if data storage ts_stick:blockstatev4 players."$(UUID)".crafter{recent_state:"up_east"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=down_west] if data storage ts_stick:blockstatev4 players."$(UUID)".crafter{recent_state:"down_west"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=down_south] if data storage ts_stick:blockstatev4 players."$(UUID)".crafter{recent_state:"down_south"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=down_north] if data storage ts_stick:blockstatev4 players."$(UUID)".crafter{recent_state:"down_north"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
$execute if entity @s[scores={ts_crafter=1}] if block ~ ~ ~ minecraft:crafter[orientation=down_east] if data storage ts_stick:blockstatev4 players."$(UUID)".crafter{recent_state:"down_east"} run return run \
    function ts_stick:process/data_cycle/crafter with entity @s
    
$execute if entity @s[scores={ts_crafter=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set from storage ts_stick:blockstatev4 players."$(UUID)".crafter.recent_state

$execute if entity @s[scores={ts_crafter=2}] if block ~ ~ ~ minecraft:crafter[crafting=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.crafting set value "true"
$execute if entity @s[scores={ts_crafter=2}] if block ~ ~ ~ minecraft:crafter[crafting=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.crafting set value "false"

$function ts_stick:process/set_block/crafter with storage ts_stick:blockstatev4 players."$(UUID)".crafter
