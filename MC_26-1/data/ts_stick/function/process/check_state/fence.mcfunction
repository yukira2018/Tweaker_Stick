


#check if nearst player has a scoreboard
#----fence
execute unless score @s ts_fence matches 1.. run scoreboard players set @s ts_fence 1

#check for current block state and stored the data
function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/east with entity @s
function ts_stick:process/block_states/west with entity @s
function ts_stick:process/block_states/north with entity @s
function ts_stick:process/block_states/south with entity @s
function ts_stick:process/block_states/waterlogged with entity @s


$data modify storage ts_stick:pack_data players."$(UUID)".fence.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".fence.east set from storage ts_stick:pack_data players."$(UUID)".temp.east
$data modify storage ts_stick:pack_data players."$(UUID)".fence.west set from storage ts_stick:pack_data players."$(UUID)".temp.west
$data modify storage ts_stick:pack_data players."$(UUID)".fence.north set from storage ts_stick:pack_data players."$(UUID)".temp.north
$data modify storage ts_stick:pack_data players."$(UUID)".fence.south set from storage ts_stick:pack_data players."$(UUID)".temp.south
$data modify storage ts_stick:pack_data players."$(UUID)".fence.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged


#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_fence=1}] if block ~ ~ ~ #minecraft:fences[east=true] run data modify storage ts_stick:pack_data players."$(UUID)".fence.east set value "false"
$execute if entity @s[scores={ts_fence=1}] if block ~ ~ ~ #minecraft:fences[east=false] run data modify storage ts_stick:pack_data players."$(UUID)".fence.east set value "true"

$execute if entity @s[scores={ts_fence=2}] if block ~ ~ ~ #minecraft:fences[west=true] run data modify storage ts_stick:pack_data players."$(UUID)".fence.west set value "false"
$execute if entity @s[scores={ts_fence=2}] if block ~ ~ ~ #minecraft:fences[west=false] run data modify storage ts_stick:pack_data players."$(UUID)".fence.west set value "true"

$execute if entity @s[scores={ts_fence=3}] if block ~ ~ ~ #minecraft:fences[north=true] run data modify storage ts_stick:pack_data players."$(UUID)".fence.north set value "false"
$execute if entity @s[scores={ts_fence=3}] if block ~ ~ ~ #minecraft:fences[north=false] run data modify storage ts_stick:pack_data players."$(UUID)".fence.north set value "true"

$execute if entity @s[scores={ts_fence=4}] if block ~ ~ ~ #minecraft:fences[south=true] run data modify storage ts_stick:pack_data players."$(UUID)".fence.south set value "false"
$execute if entity @s[scores={ts_fence=4}] if block ~ ~ ~ #minecraft:fences[south=false] run data modify storage ts_stick:pack_data players."$(UUID)".fence.south set value "true"

$function ts_stick:process/set_block/fence with storage ts_stick:pack_data players."$(UUID)".fence