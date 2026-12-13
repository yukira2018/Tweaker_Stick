$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.facing set value north
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.facing set value west
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.facing set value east
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.facing set value south

$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[slot_0_occupied=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.slot_0_occupied set value "false"
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[slot_0_occupied=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.slot_0_occupied set value "true"

$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[slot_1_occupied=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.slot_1_occupied set value "false"
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[slot_1_occupied=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.slot_1_occupied set value "true"

$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[slot_2_occupied=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.slot_2_occupied set value "false"
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[slot_2_occupied=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.slot_2_occupied set value "true"

$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[slot_3_occupied=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.slot_3_occupied set value "false"
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[slot_3_occupied=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.slot_3_occupied set value "true"

$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[slot_4_occupied=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.slot_4_occupied set value "false"
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[slot_4_occupied=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.slot_4_occupied set value "true"

$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[slot_5_occupied=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.slot_5_occupied set value "false"
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[slot_5_occupied=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.slot_5_occupied set value "true"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.facing

$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/chiseled_bookshelf with entity @s
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/chiseled_bookshelf with entity @s
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/chiseled_bookshelf with entity @s
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/chiseled_bookshelf with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.facing set from storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.recent_state_facing

$function ts_stick:process/set_block/chiseled_bookshelf with storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf