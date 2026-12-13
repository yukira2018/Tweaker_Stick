execute unless score @s ts_rs matches 1.. run scoreboard players set @s ts_rs 1

#get_data
function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/face with entity @s
function ts_stick:process/block_states/powered with entity @s


$data modify storage ts_stick:pack_data players."$(UUID)".rs.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".rs.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".rs.face set from storage ts_stick:pack_data players."$(UUID)".temp.face
$data modify storage ts_stick:pack_data players."$(UUID)".rs.powered set from storage ts_stick:pack_data players."$(UUID)".temp.powered

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".rs.recent_state_facing run data modify storage ts_stick:pack_data players."$(UUID)".rs.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".rs.facing
$execute unless data storage ts_stick:pack_data players."$(UUID)".rs.recent_state_face run data modify storage ts_stick:pack_data players."$(UUID)".rs.recent_state_face set from storage ts_stick:pack_data players."$(UUID)".rs.face

#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_rs=1}] if block ~ ~ ~ #ts_stick:ts_rs[facing=north] if data storage ts_stick:pack_data players."$(UUID)".rs{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/rs with entity @s
$execute if entity @s[scores={ts_rs=1}] if block ~ ~ ~ #ts_stick:ts_rs[facing=south] if data storage ts_stick:pack_data players."$(UUID)".rs{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/rs with entity @s
$execute if entity @s[scores={ts_rs=1}] if block ~ ~ ~ #ts_stick:ts_rs[facing=east] if data storage ts_stick:pack_data players."$(UUID)".rs{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/rs with entity @s
$execute if entity @s[scores={ts_rs=1}] if block ~ ~ ~ #ts_stick:ts_rs[facing=west] if data storage ts_stick:pack_data players."$(UUID)".rs{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/rs with entity @s

$execute if entity @s[scores={ts_rs=2}] if block ~ ~ ~ #ts_stick:ts_rs[face=ceiling] if data storage ts_stick:pack_data players."$(UUID)".rs{recent_state_face:"ceiling"} run return run \
    function ts_stick:process/data_cycle/rs with entity @s
$execute if entity @s[scores={ts_rs=2}] if block ~ ~ ~ #ts_stick:ts_rs[face=floor] if data storage ts_stick:pack_data players."$(UUID)".rs{recent_state_face:"floor"} run return run \
    function ts_stick:process/data_cycle/rs with entity @s
$execute if entity @s[scores={ts_rs=2}] if block ~ ~ ~ #ts_stick:ts_rs[face=wall] if data storage ts_stick:pack_data players."$(UUID)".rs{recent_state_face:"wall"} run return run \
    function ts_stick:process/data_cycle/rs with entity @s

$execute if score @s ts_rs matches 3 if block ~ ~ ~ #ts_stick:ts_rs[powered=true] run data modify storage ts_stick:pack_data players."$(UUID)".rs.powered set value "false"
$execute if score @s ts_rs matches 3 if block ~ ~ ~ #ts_stick:ts_rs[powered=false] run data modify storage ts_stick:pack_data players."$(UUID)".rs.powered set value "true"



$execute if entity @s[scores={ts_rs=1}] run data modify storage ts_stick:pack_data players."$(UUID)".rs.facing set from storage ts_stick:pack_data players."$(UUID)".rs.recent_state_facing
$execute if entity @s[scores={ts_rs=2}] run data modify storage ts_stick:pack_data players."$(UUID)".rs.face set from storage ts_stick:pack_data players."$(UUID)".rs.recent_state_face

$function ts_stick:process/set_block/rs with storage ts_stick:pack_data players."$(UUID)".rs