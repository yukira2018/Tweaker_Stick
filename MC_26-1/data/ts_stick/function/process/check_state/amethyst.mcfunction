function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/waterlogged with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".amethyst.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".amethyst.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".amethyst.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".amethyst.recent_state run data modify storage ts_stick:pack_data players."$(UUID)".amethyst.recent_state set from storage ts_stick:pack_data players."$(UUID)".amethyst.facing


#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=up] if data storage ts_stick:pack_data players."$(UUID)".amethyst{recent_state:"up"} run return run function ts_stick:process/data_cycle/amethyst with entity @s
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=down] if data storage ts_stick:pack_data players."$(UUID)".amethyst{recent_state:"down"} run return run function ts_stick:process/data_cycle/amethyst with entity @s
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=north] if data storage ts_stick:pack_data players."$(UUID)".amethyst{recent_state:"north"} run return run function ts_stick:process/data_cycle/amethyst with entity @s
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=east] if data storage ts_stick:pack_data players."$(UUID)".amethyst{recent_state:"east"} run return run function ts_stick:process/data_cycle/amethyst with entity @s
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=south] if data storage ts_stick:pack_data players."$(UUID)".amethyst{recent_state:"south"} run return run function ts_stick:process/data_cycle/amethyst with entity @s
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=west] if data storage ts_stick:pack_data players."$(UUID)".amethyst{recent_state:"west"} run return run function ts_stick:process/data_cycle/amethyst with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".amethyst.facing set from storage ts_stick:pack_data players."$(UUID)".amethyst.recent_state

$function ts_stick:process/set_block/amethyst with storage ts_stick:pack_data players."$(UUID)".amethyst