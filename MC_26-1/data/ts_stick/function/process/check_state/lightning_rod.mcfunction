#get data
function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/waterlogged with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".lightning_rod.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".lightning_rod.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".lightning_rod.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".lightning_rod.recent_state run data modify storage ts_stick:pack_data players."$(UUID)".lightning_rod.recent_state set from storage ts_stick:pack_data players."$(UUID)".lightning_rod.facing

$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=up] if data storage ts_stick:pack_data players."$(UUID)".lightning_rod{recent_state:"up"} run return run \
    function ts_stick:process/data_cycle/lightning_rod with entity @s

$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=down] if data storage ts_stick:pack_data players."$(UUID)".lightning_rod{recent_state:"down"} run return run \
    function ts_stick:process/data_cycle/lightning_rod with entity @s

$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=north] if data storage ts_stick:pack_data players."$(UUID)".lightning_rod{recent_state:"north"} run return run \
    function ts_stick:process/data_cycle/lightning_rod with entity @s

$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=east] if data storage ts_stick:pack_data players."$(UUID)".lightning_rod{recent_state:"east"} run return run \
    function ts_stick:process/data_cycle/lightning_rod with entity @s

$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=south] if data storage ts_stick:pack_data players."$(UUID)".lightning_rod{recent_state:"south"} run return run \
    function ts_stick:process/data_cycle/lightning_rod with entity @s

$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=west] if data storage ts_stick:pack_data players."$(UUID)".lightning_rod{recent_state:"west"} run return run \
    function ts_stick:process/data_cycle/lightning_rod with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".lightning_rod.facing set from storage ts_stick:pack_data players."$(UUID)".lightning_rod.recent_state

$function ts_stick:process/set_block/lightning_rod with storage ts_stick:pack_data players."$(UUID)".lightning_rod