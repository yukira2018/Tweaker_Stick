#get_data
function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/facing with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".torch.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".torch.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".torch.recent_state run data modify storage ts_stick:pack_data players."$(UUID)".torch.recent_state set from storage ts_stick:pack_data players."$(UUID)".torch.facing


#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if block ~ ~ ~ #ts_stick:ts_torch[facing=north] if data storage ts_stick:pack_data players."$(UUID)".torch{facing:"north"} run return run \
    function ts_stick:process/data_cycle/torch with entity @s
$execute if block ~ ~ ~ #ts_stick:ts_torch[facing=east] if data storage ts_stick:pack_data players."$(UUID)".torch{facing:"east"} run return run \
    function ts_stick:process/data_cycle/torch with entity @s
$execute if block ~ ~ ~ #ts_stick:ts_torch[facing=west] if data storage ts_stick:pack_data players."$(UUID)".torch{facing:"west"} run return run \
    function ts_stick:process/data_cycle/torch with entity @s
$execute if block ~ ~ ~ #ts_stick:ts_torch[facing=south] if data storage ts_stick:pack_data players."$(UUID)".torch{facing:"south"} run return run \
    function ts_stick:process/data_cycle/torch with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".torch.facing set from storage ts_stick:pack_data players."$(UUID)".torch.recent_state

$function ts_stick:process/set_block/torch with storage ts_stick:pack_data players."$(UUID)".torch
