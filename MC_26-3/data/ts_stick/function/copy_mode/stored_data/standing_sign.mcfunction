#get_data
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=0] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set value 0
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=1] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set value 1
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=2] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set value 2
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=3] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set value 3
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=4] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set value 4
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=5] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set value 5
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=6] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set value 6
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=7] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set value 7
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=8] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set value 8
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=9] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set value 9
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=10] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set value 10
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=11] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set value 11
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=12] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set value 12
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=13] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set value 13
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=14] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set value 14
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=15] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set value 15
$execute if block ~ ~ ~ #ts_stick:standing_signs[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.waterlogged set value "false"
$execute if block ~ ~ ~ #ts_stick:standing_signs[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.waterlogged set value "true"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.recent_state run data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation

#check
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=0] if data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs{recent_state:0} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=1] if data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs{recent_state:1} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=2] if data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs{recent_state:2} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=3] if data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs{recent_state:3} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=4] if data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs{recent_state:4} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=5] if data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs{recent_state:5} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=6] if data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs{recent_state:6} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=7] if data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs{recent_state:7} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=8] if data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs{recent_state:8} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=9] if data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs{recent_state:9} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=10] if data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs{recent_state:10} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=11] if data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs{recent_state:11} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=12] if data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs{recent_state:12} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=13] if data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs{recent_state:13} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=14] if data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs{recent_state:14} run return run function ts_stick:process/data_cycle/standing_sign with entity @s
$execute if block ~ ~ ~ #ts_stick:standing_signs[rotation=15] if data storage ts_stick:blockstatev4 players."$(UUID)".standing_signs{recent_state:15} run return run function ts_stick:process/data_cycle/standing_sign with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.rotation set from storage ts_stick:blockstatev4 players."$(UUID)".standing_signs.recent_state

$function ts_stick:process/set_block/standing_sign with storage ts_stick:blockstatev4 players."$(UUID)".standing_signs
