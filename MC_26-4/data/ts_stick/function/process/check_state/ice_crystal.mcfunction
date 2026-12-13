function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/waterlogged with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".ice_crystal.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".ice_crystal.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged


$execute unless data storage ts_stick:pack_data players."$(UUID)".ice_crystal.recent_state run data modify storage ts_stick:pack_data players."$(UUID)".ice_crystal.recent_state set from storage ts_stick:pack_data players."$(UUID)".ice_crystal.facing


#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if block ~ ~ ~ minecraft:ice_crystal[facing=up] if data storage ts_stick:pack_data players."$(UUID)".ice_crystal{recent_state:"up"} run return run function ts_stick:process/data_cycle/ice_crystal with entity @s
$execute if block ~ ~ ~ minecraft:ice_crystal[facing=down] if data storage ts_stick:pack_data players."$(UUID)".ice_crystal{recent_state:"down"} run return run function ts_stick:process/data_cycle/ice_crystal with entity @s
$execute if block ~ ~ ~ minecraft:ice_crystal[facing=north] if data storage ts_stick:pack_data players."$(UUID)".ice_crystal{recent_state:"north"} run return run function ts_stick:process/data_cycle/ice_crystal with entity @s
$execute if block ~ ~ ~ minecraft:ice_crystal[facing=east] if data storage ts_stick:pack_data players."$(UUID)".ice_crystal{recent_state:"east"} run return run function ts_stick:process/data_cycle/ice_crystal with entity @s
$execute if block ~ ~ ~ minecraft:ice_crystal[facing=south] if data storage ts_stick:pack_data players."$(UUID)".ice_crystal{recent_state:"south"} run return run function ts_stick:process/data_cycle/ice_crystal with entity @s
$execute if block ~ ~ ~ minecraft:ice_crystal[facing=west] if data storage ts_stick:pack_data players."$(UUID)".ice_crystal{recent_state:"west"} run return run function ts_stick:process/data_cycle/ice_crystal with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".ice_crystal.facing set from storage ts_stick:pack_data players."$(UUID)".ice_crystal.recent_state

$function ts_stick:process/set_block/ice_crystal with storage ts_stick:pack_data players."$(UUID)".ice_crystal