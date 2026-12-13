execute unless score @s ts_bamboo matches 1.. run scoreboard players set @s ts_bamboo 1
#get_data
function ts_stick:process/block_states/age with entity @s
function ts_stick:process/block_states/leaves with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".bamboo.age set from storage ts_stick:pack_data players."$(UUID)".temp.age
$data modify storage ts_stick:pack_data players."$(UUID)".bamboo.leaves set from storage ts_stick:pack_data players."$(UUID)".temp.leaves

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".bamboo.recent_state_leaves run data modify storage ts_stick:pack_data players."$(UUID)".bamboo.recent_state_leaves set from storage ts_stick:pack_data players."$(UUID)".bamboo.leaves



#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_bamboo=1}] if block ~ ~ ~ bamboo[leaves=none] if data storage ts_stick:pack_data players."$(UUID)".bamboo{recent_state_leaves:"none"} run return run function ts_stick:process/data_cycle/bamboo with entity @s
$execute if entity @s[scores={ts_bamboo=1}] if block ~ ~ ~ bamboo[leaves=small] if data storage ts_stick:pack_data players."$(UUID)".bamboo{recent_state_leaves:"small"} run return run function ts_stick:process/data_cycle/bamboo with entity @s
$execute if entity @s[scores={ts_bamboo=1}] if block ~ ~ ~ bamboo[leaves=large] if data storage ts_stick:pack_data players."$(UUID)".bamboo{recent_state_leaves:"large"} run return run function ts_stick:process/data_cycle/bamboo with entity @s

$execute if entity @s[scores={ts_bamboo=1}] run data modify storage ts_stick:pack_data players."$(UUID)".bamboo.leaves set from storage ts_stick:pack_data players."$(UUID)".bamboo.recent_state_leaves

$execute if entity @s[scores={ts_bamboo=2}] if block ~ ~ ~ minecraft:bamboo[age=0] run data modify storage ts_stick:pack_data players."$(UUID)".bamboo.age set value 1
$execute if entity @s[scores={ts_bamboo=2}] if block ~ ~ ~ minecraft:bamboo[age=1] run data modify storage ts_stick:pack_data players."$(UUID)".bamboo.age set value 0

#function ts_stick:process/data_replacer/process with entity @s
#$data modify storage ts_stick:pack_data players."$(UUID)".bamboo.leaves set from storage ts_stick:pack_data players."$(UUID)".temp.data
#$data modify storage ts_stick:pack_data players."$(UUID)".bamboo.age set from storage ts_stick:pack_data players."$(UUID)".temp.data
#$data remove storage ts_stick:pack_data players."$(UUID)".temp


$function ts_stick:process/set_block/bamboo with storage ts_stick:pack_data players."$(UUID)".bamboo

