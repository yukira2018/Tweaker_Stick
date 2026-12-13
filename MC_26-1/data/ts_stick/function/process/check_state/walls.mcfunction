#check if nearst player has a scoreboard
#----Walls
execute unless score @s ts_walls matches 1.. run scoreboard players set @s ts_walls 1

#get_data
function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/east with entity @s
function ts_stick:process/block_states/west with entity @s
function ts_stick:process/block_states/north with entity @s
function ts_stick:process/block_states/south with entity @s
function ts_stick:process/block_states/up with entity @s
function ts_stick:process/block_states/waterlogged with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".walls.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".walls.east set from storage ts_stick:pack_data players."$(UUID)".temp.east
$data modify storage ts_stick:pack_data players."$(UUID)".walls.west set from storage ts_stick:pack_data players."$(UUID)".temp.west
$data modify storage ts_stick:pack_data players."$(UUID)".walls.north set from storage ts_stick:pack_data players."$(UUID)".temp.north
$data modify storage ts_stick:pack_data players."$(UUID)".walls.south set from storage ts_stick:pack_data players."$(UUID)".temp.south
$data modify storage ts_stick:pack_data players."$(UUID)".walls.up set from storage ts_stick:pack_data players."$(UUID)".temp.up
$data modify storage ts_stick:pack_data players."$(UUID)".walls.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".walls.recent_state_east run data modify storage ts_stick:pack_data players."$(UUID)".walls.recent_state_east set from storage ts_stick:pack_data players."$(UUID)".walls.east
$execute unless data storage ts_stick:pack_data players."$(UUID)".walls.recent_state_west run data modify storage ts_stick:pack_data players."$(UUID)".walls.recent_state_west set from storage ts_stick:pack_data players."$(UUID)".walls.west
$execute unless data storage ts_stick:pack_data players."$(UUID)".walls.recent_state_south run data modify storage ts_stick:pack_data players."$(UUID)".walls.recent_state_south set from storage ts_stick:pack_data players."$(UUID)".walls.south
$execute unless data storage ts_stick:pack_data players."$(UUID)".walls.recent_state_north run data modify storage ts_stick:pack_data players."$(UUID)".walls.recent_state_north set from storage ts_stick:pack_data players."$(UUID)".walls.north


#checked if Block state match with "recent_state" data, if match then run data cycle


$execute if entity @s[scores={ts_walls=1}] if block ~ ~ ~ #ts_stick:ts_walls[west=none] if data storage ts_stick:pack_data players."$(UUID)".walls{recent_state_west:"none"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s
$execute if entity @s[scores={ts_walls=1}] if block ~ ~ ~ #ts_stick:ts_walls[west=low] if data storage ts_stick:pack_data players."$(UUID)".walls{recent_state_west:"low"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s
$execute if entity @s[scores={ts_walls=1}] if block ~ ~ ~ #ts_stick:ts_walls[west=tall] if data storage ts_stick:pack_data players."$(UUID)".walls{recent_state_west:"tall"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s

$execute if entity @s[scores={ts_walls=2}] if block ~ ~ ~ #ts_stick:ts_walls[east=none] if data storage ts_stick:pack_data players."$(UUID)".walls{recent_state_east:"none"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s
$execute if entity @s[scores={ts_walls=2}] if block ~ ~ ~ #ts_stick:ts_walls[east=low] if data storage ts_stick:pack_data players."$(UUID)".walls{recent_state_east:"low"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s
$execute if entity @s[scores={ts_walls=2}] if block ~ ~ ~ #ts_stick:ts_walls[east=tall] if data storage ts_stick:pack_data players."$(UUID)".walls{recent_state_east:"tall"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s

$execute if entity @s[scores={ts_walls=3}] if block ~ ~ ~ #ts_stick:ts_walls[north=none] if data storage ts_stick:pack_data players."$(UUID)".walls{recent_state_north:"none"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s
$execute if entity @s[scores={ts_walls=3}] if block ~ ~ ~ #ts_stick:ts_walls[north=low] if data storage ts_stick:pack_data players."$(UUID)".walls{recent_state_north:"low"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s
$execute if entity @s[scores={ts_walls=3}] if block ~ ~ ~ #ts_stick:ts_walls[north=tall] if data storage ts_stick:pack_data players."$(UUID)".walls{recent_state_north:"tall"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s

$execute if entity @s[scores={ts_walls=4}] if block ~ ~ ~ #ts_stick:ts_walls[south=none] if data storage ts_stick:pack_data players."$(UUID)".walls{recent_state_south:"none"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s
$execute if entity @s[scores={ts_walls=4}] if block ~ ~ ~ #ts_stick:ts_walls[south=low] if data storage ts_stick:pack_data players."$(UUID)".walls{recent_state_south:"low"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s
$execute if entity @s[scores={ts_walls=4}] if block ~ ~ ~ #ts_stick:ts_walls[south=tall] if data storage ts_stick:pack_data players."$(UUID)".walls{recent_state_south:"tall"} run return run \
    function ts_stick:process/data_cycle/walls with entity @s


$execute if entity @s[scores={ts_walls=1}] run data modify storage ts_stick:pack_data players."$(UUID)".walls.west set from storage ts_stick:pack_data players."$(UUID)".walls.recent_state_west
$execute if entity @s[scores={ts_walls=2}] run data modify storage ts_stick:pack_data players."$(UUID)".walls.east set from storage ts_stick:pack_data players."$(UUID)".walls.recent_state_east
$execute if entity @s[scores={ts_walls=3}] run data modify storage ts_stick:pack_data players."$(UUID)".walls.north set from storage ts_stick:pack_data players."$(UUID)".walls.recent_state_north
$execute if entity @s[scores={ts_walls=4}] run data modify storage ts_stick:pack_data players."$(UUID)".walls.south set from storage ts_stick:pack_data players."$(UUID)".walls.recent_state_south

$execute if entity @s[scores={ts_walls=5}] if block ~ ~ ~ #ts_stick:ts_walls[up=false] run data modify storage ts_stick:pack_data players."$(UUID)".walls.up set value "true"
$execute if entity @s[scores={ts_walls=5}] if block ~ ~ ~ #ts_stick:ts_walls[up=true] run data modify storage ts_stick:pack_data players."$(UUID)".walls.up set value "false"


$function ts_stick:process/set_block/walls with storage ts_stick:pack_data players."$(UUID)".walls