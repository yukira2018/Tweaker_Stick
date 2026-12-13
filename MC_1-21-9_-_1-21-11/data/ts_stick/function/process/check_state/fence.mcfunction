


#check if nearst player has a scoreboard
#----fence
execute unless score @s ts_fence matches 1.. run scoreboard players set @s ts_fence 1

#check for current block state and stored the data
$execute if block ~ ~ ~ #ts_stick:ts_fence[east=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.east set value "true"
$execute if block ~ ~ ~ #ts_stick:ts_fence[east=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.east set value "false"

$execute if block ~ ~ ~ #ts_stick:ts_fence[west=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.west set value "true"
$execute if block ~ ~ ~ #ts_stick:ts_fence[west=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.west set value "false"

$execute if block ~ ~ ~ #ts_stick:ts_fence[north=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.north set value "true"
$execute if block ~ ~ ~ #ts_stick:ts_fence[north=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.north set value "false"

$execute if block ~ ~ ~ #ts_stick:ts_fence[south=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.south set value "true"
$execute if block ~ ~ ~ #ts_stick:ts_fence[south=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.south set value "false"

$execute if block ~ ~ ~ #ts_stick:ts_fence[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.waterlogged set value "false"
$execute if block ~ ~ ~ #ts_stick:ts_fence[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.waterlogged set value "true"



#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_fence=1}] if block ~ ~ ~ #ts_stick:ts_fence[east=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.east set value "false"
$execute if entity @s[scores={ts_fence=1}] if block ~ ~ ~ #ts_stick:ts_fence[east=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.east set value "true"

$execute if entity @s[scores={ts_fence=2}] if block ~ ~ ~ #ts_stick:ts_fence[west=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.west set value "false"
$execute if entity @s[scores={ts_fence=2}] if block ~ ~ ~ #ts_stick:ts_fence[west=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.west set value "true"

$execute if entity @s[scores={ts_fence=3}] if block ~ ~ ~ #ts_stick:ts_fence[north=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.north set value "false"
$execute if entity @s[scores={ts_fence=3}] if block ~ ~ ~ #ts_stick:ts_fence[north=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.north set value "true"

$execute if entity @s[scores={ts_fence=4}] if block ~ ~ ~ #ts_stick:ts_fence[south=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.south set value "false"
$execute if entity @s[scores={ts_fence=4}] if block ~ ~ ~ #ts_stick:ts_fence[south=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".fence.south set value "true"

$function ts_stick:process/set_block/fence with storage ts_stick:blockstatev4 players."$(UUID)".fence