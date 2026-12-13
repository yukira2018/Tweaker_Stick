#get_data
$execute if block ~ ~ ~ #ts_stick:ts_torch[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".torch.facing set value north
$execute if block ~ ~ ~ #ts_stick:ts_torch[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".torch.facing set value east
$execute if block ~ ~ ~ #ts_stick:ts_torch[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".torch.facing set value west
$execute if block ~ ~ ~ #ts_stick:ts_torch[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".torch.facing set value south

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".torch.recent_state run data modify storage ts_stick:blockstatev4 players."$(UUID)".torch.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".torch.facing


#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if block ~ ~ ~ #ts_stick:ts_torch[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".torch{facing:"north"} run return run \
    function ts_stick:process/data_cycle/torch with entity @s
$execute if block ~ ~ ~ #ts_stick:ts_torch[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".torch{facing:"east"} run return run \
    function ts_stick:process/data_cycle/torch with entity @s
$execute if block ~ ~ ~ #ts_stick:ts_torch[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".torch{facing:"west"} run return run \
    function ts_stick:process/data_cycle/torch with entity @s
$execute if block ~ ~ ~ #ts_stick:ts_torch[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".torch{facing:"south"} run return run \
    function ts_stick:process/data_cycle/torch with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".torch.facing set from storage ts_stick:blockstatev4 players."$(UUID)".torch.recent_state

$function ts_stick:process/set_block/torch with storage ts_stick:blockstatev4 players."$(UUID)".torch
