#check if nearst player has a scoreboard
#----Walls
execute unless score @s ts_walls matches 1.. run scoreboard players set @s ts_walls 1

#get_data
$execute if block ~ ~ ~ #ts_stick:ts_walls[east=none] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.east set value none
$execute if block ~ ~ ~ #ts_stick:ts_walls[east=low] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.east set value low
$execute if block ~ ~ ~ #ts_stick:ts_walls[east=tall] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.east set value tall

$execute if block ~ ~ ~ #ts_stick:ts_walls[west=none] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.west set value none
$execute if block ~ ~ ~ #ts_stick:ts_walls[west=low] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.west set value low
$execute if block ~ ~ ~ #ts_stick:ts_walls[west=tall] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.west set value tall

$execute if block ~ ~ ~ #ts_stick:ts_walls[south=none] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.south set value none
$execute if block ~ ~ ~ #ts_stick:ts_walls[south=low] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.south set value low
$execute if block ~ ~ ~ #ts_stick:ts_walls[south=tall] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.south set value tall

$execute if block ~ ~ ~ #ts_stick:ts_walls[north=none] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.north set value none
$execute if block ~ ~ ~ #ts_stick:ts_walls[north=low] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.north set value low
$execute if block ~ ~ ~ #ts_stick:ts_walls[north=tall] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.north set value tall

$execute if block ~ ~ ~ #ts_stick:ts_walls[up=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.up set value "false"
$execute if block ~ ~ ~ #ts_stick:ts_walls[up=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.up set value "true"

$execute if block ~ ~ ~ #ts_stick:ts_walls[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.waterlogged set value "false"
$execute if block ~ ~ ~ #ts_stick:ts_walls[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.waterlogged set value "true"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".walls.recent_state_east run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.recent_state_east set from storage ts_stick:blockstatev4 players."$(UUID)".walls.east
$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".walls.recent_state_west run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.recent_state_west set from storage ts_stick:blockstatev4 players."$(UUID)".walls.west
$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".walls.recent_state_south run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.recent_state_south set from storage ts_stick:blockstatev4 players."$(UUID)".walls.south
$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".walls.recent_state_north run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.recent_state_north set from storage ts_stick:blockstatev4 players."$(UUID)".walls.north


#checked if Block state match with "recent_state" data, if match then run data cycle


$execute if entity @s[scores={ts_walls=1}] if block ~ ~ ~ #ts_stick:ts_walls[west=none] if data storage ts_stick:blockstatev4 players."$(UUID)".walls{recent_state_west:"none"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s
$execute if entity @s[scores={ts_walls=1}] if block ~ ~ ~ #ts_stick:ts_walls[west=low] if data storage ts_stick:blockstatev4 players."$(UUID)".walls{recent_state_west:"low"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s
$execute if entity @s[scores={ts_walls=1}] if block ~ ~ ~ #ts_stick:ts_walls[west=tall] if data storage ts_stick:blockstatev4 players."$(UUID)".walls{recent_state_west:"tall"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s

$execute if entity @s[scores={ts_walls=2}] if block ~ ~ ~ #ts_stick:ts_walls[east=none] if data storage ts_stick:blockstatev4 players."$(UUID)".walls{recent_state_east:"none"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s
$execute if entity @s[scores={ts_walls=2}] if block ~ ~ ~ #ts_stick:ts_walls[east=low] if data storage ts_stick:blockstatev4 players."$(UUID)".walls{recent_state_east:"low"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s
$execute if entity @s[scores={ts_walls=2}] if block ~ ~ ~ #ts_stick:ts_walls[east=tall] if data storage ts_stick:blockstatev4 players."$(UUID)".walls{recent_state_east:"tall"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s

$execute if entity @s[scores={ts_walls=3}] if block ~ ~ ~ #ts_stick:ts_walls[north=none] if data storage ts_stick:blockstatev4 players."$(UUID)".walls{recent_state_north:"none"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s
$execute if entity @s[scores={ts_walls=3}] if block ~ ~ ~ #ts_stick:ts_walls[north=low] if data storage ts_stick:blockstatev4 players."$(UUID)".walls{recent_state_north:"low"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s
$execute if entity @s[scores={ts_walls=3}] if block ~ ~ ~ #ts_stick:ts_walls[north=tall] if data storage ts_stick:blockstatev4 players."$(UUID)".walls{recent_state_north:"tall"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s

$execute if entity @s[scores={ts_walls=4}] if block ~ ~ ~ #ts_stick:ts_walls[south=none] if data storage ts_stick:blockstatev4 players."$(UUID)".walls{recent_state_south:"none"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s
$execute if entity @s[scores={ts_walls=4}] if block ~ ~ ~ #ts_stick:ts_walls[south=low] if data storage ts_stick:blockstatev4 players."$(UUID)".walls{recent_state_south:"low"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s
$execute if entity @s[scores={ts_walls=4}] if block ~ ~ ~ #ts_stick:ts_walls[south=tall] if data storage ts_stick:blockstatev4 players."$(UUID)".walls{recent_state_south:"tall"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s


$execute if entity @s[scores={ts_walls=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.west set from storage ts_stick:blockstatev4 players."$(UUID)".walls.recent_state_west
$execute if entity @s[scores={ts_walls=2}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.east set from storage ts_stick:blockstatev4 players."$(UUID)".walls.recent_state_east
$execute if entity @s[scores={ts_walls=3}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.north set from storage ts_stick:blockstatev4 players."$(UUID)".walls.recent_state_north
$execute if entity @s[scores={ts_walls=4}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.south set from storage ts_stick:blockstatev4 players."$(UUID)".walls.recent_state_south

$execute if entity @s[scores={ts_walls=5}] if block ~ ~ ~ #ts_stick:ts_walls[up=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.up set value "true"
$execute if entity @s[scores={ts_walls=5}] if block ~ ~ ~ #ts_stick:ts_walls[up=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.up set value "false"


$function ts_stick:process/set_block/walls with storage ts_stick:blockstatev4 players."$(UUID)".walls