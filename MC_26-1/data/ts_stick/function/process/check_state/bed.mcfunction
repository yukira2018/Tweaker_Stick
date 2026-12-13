execute unless score @s ts_bed matches 1.. run scoreboard players set @s ts_bed 1

#get_data
function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/occupied with entity @s
function ts_stick:process/block_states/part with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".bed.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".bed.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".bed.occupied set from storage ts_stick:pack_data players."$(UUID)".temp.occupied
$data modify storage ts_stick:pack_data players."$(UUID)".bed.part set from storage ts_stick:pack_data players."$(UUID)".temp.part

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".bed.recent_state run data modify storage ts_stick:pack_data players."$(UUID)".bed.recent_state set from storage ts_stick:pack_data players."$(UUID)".bed.facing



#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_bed=1}] if block ~ ~ ~ #ts_stick:beds[facing=north] if data storage ts_stick:pack_data players."$(UUID)".bed{recent_state:"north"} run return run function ts_stick:process/data_cycle/bed with entity @s
$execute if entity @s[scores={ts_bed=1}] if block ~ ~ ~ #ts_stick:beds[facing=south] if data storage ts_stick:pack_data players."$(UUID)".bed{recent_state:"south"} run return run function ts_stick:process/data_cycle/bed with entity @s
$execute if entity @s[scores={ts_bed=1}] if block ~ ~ ~ #ts_stick:beds[facing=east] if data storage ts_stick:pack_data players."$(UUID)".bed{recent_state:"east"} run return run function ts_stick:process/data_cycle/bed with entity @s
$execute if entity @s[scores={ts_bed=1}] if block ~ ~ ~ #ts_stick:beds[facing=west] if data storage ts_stick:pack_data players."$(UUID)".bed{recent_state:"west"} run return run function ts_stick:process/data_cycle/bed with entity @s


$execute if entity @s[scores={ts_bed=1}] run data modify storage ts_stick:pack_data players."$(UUID)".bed.facing set from storage ts_stick:pack_data players."$(UUID)".bed.recent_state

$execute if entity @s[scores={ts_bed=2}] if block ~ ~ ~ #ts_stick:beds[part=head] run data modify storage ts_stick:pack_data players."$(UUID)".bed.part set value "foot"
$execute if entity @s[scores={ts_bed=2}] if block ~ ~ ~ #ts_stick:beds[part=foot] run data modify storage ts_stick:pack_data players."$(UUID)".bed.part set value "head"


$function ts_stick:process/set_block/bed with storage ts_stick:pack_data players."$(UUID)".bed

