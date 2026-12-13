function ts_stick:process/block_states/facing with entity @s
function ts_stick:process/block_states/slot_0_occupied with entity @s
function ts_stick:process/block_states/slot_1_occupied with entity @s
function ts_stick:process/block_states/slot_2_occupied with entity @s
function ts_stick:process/block_states/slot_3_occupied with entity @s
function ts_stick:process/block_states/slot_4_occupied with entity @s
function ts_stick:process/block_states/slot_5_occupied with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing
$data modify storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf.slot_0_occupied set from storage ts_stick:pack_data players."$(UUID)".temp.slot_0_occupied
$data modify storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf.slot_1_occupied set from storage ts_stick:pack_data players."$(UUID)".temp.slot_1_occupied
$data modify storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf.slot_2_occupied set from storage ts_stick:pack_data players."$(UUID)".temp.slot_2_occupied
$data modify storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf.slot_3_occupied set from storage ts_stick:pack_data players."$(UUID)".temp.slot_3_occupied
$data modify storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf.slot_4_occupied set from storage ts_stick:pack_data players."$(UUID)".temp.slot_4_occupied
$data modify storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf.slot_5_occupied set from storage ts_stick:pack_data players."$(UUID)".temp.slot_5_occupied

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf.recent_state_facing run \
    data modify storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf.facing

$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=north] if data storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/chiseled_bookshelf with entity @s
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=west] if data storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/chiseled_bookshelf with entity @s
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=east] if data storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/chiseled_bookshelf with entity @s
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=south] if data storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/chiseled_bookshelf with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf.facing set from storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf.recent_state_facing

$function ts_stick:process/set_block/chiseled_bookshelf with storage ts_stick:pack_data players."$(UUID)".chiseled_bookshelf