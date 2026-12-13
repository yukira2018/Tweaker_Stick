execute unless score @s ts_bamboo matches 1.. run scoreboard players set @s ts_bamboo 1
#get_data
$execute if block ~ ~ ~ bamboo[age=0] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bamboo.age set value 0
$execute if block ~ ~ ~ bamboo[age=1] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bamboo.age set value 1

$execute if block ~ ~ ~ bamboo[leaves=none] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bamboo.leaves set value none
$execute if block ~ ~ ~ bamboo[leaves=small] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bamboo.leaves set value small
$execute if block ~ ~ ~ bamboo[leaves=large] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bamboo.leaves set value large

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".bamboo.recent_state_leaves run data modify storage ts_stick:blockstatev4 players."$(UUID)".bamboo.recent_state_leaves set from storage ts_stick:blockstatev4 players."$(UUID)".bamboo.leaves



#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_bamboo=1}] if block ~ ~ ~ bamboo[leaves=none] if data storage ts_stick:blockstatev4 players."$(UUID)".bamboo{recent_state_leaves:"none"} run return run function ts_stick:process/data_cycle/bamboo with entity @s
$execute if entity @s[scores={ts_bamboo=1}] if block ~ ~ ~ bamboo[leaves=small] if data storage ts_stick:blockstatev4 players."$(UUID)".bamboo{recent_state_leaves:"small"} run return run function ts_stick:process/data_cycle/bamboo with entity @s
$execute if entity @s[scores={ts_bamboo=1}] if block ~ ~ ~ bamboo[leaves=large] if data storage ts_stick:blockstatev4 players."$(UUID)".bamboo{recent_state_leaves:"large"} run return run function ts_stick:process/data_cycle/bamboo with entity @s

$execute if entity @s[scores={ts_bamboo=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bamboo.leaves set from storage ts_stick:blockstatev4 players."$(UUID)".bamboo.recent_state_leaves

$execute if entity @s[scores={ts_bamboo=2}] if block ~ ~ ~ minecraft:bamboo[age=0] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bamboo.age set value 1
$execute if entity @s[scores={ts_bamboo=2}] if block ~ ~ ~ minecraft:bamboo[age=1] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bamboo.age set value 0

$function ts_stick:process/set_block/bamboo with storage ts_stick:blockstatev4 players."$(UUID)".bamboo

