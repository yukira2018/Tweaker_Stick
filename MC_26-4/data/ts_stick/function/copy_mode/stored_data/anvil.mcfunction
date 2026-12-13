$execute if block ~ ~ ~ #ts_stick:anvil[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".anvil.facing set value north
$execute if block ~ ~ ~ #ts_stick:anvil[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".anvil.facing set value east
$execute if block ~ ~ ~ #ts_stick:anvil[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".anvil.facing set value west
$execute if block ~ ~ ~ #ts_stick:anvil[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".anvil.facing set value south

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".anvil.recent_state run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".anvil.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".anvil.facing

$execute if block ~ ~ ~ #ts_stick:anvil[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".anvil{recent_state:"north"} run return run \
    function ts_stick:process/data_cycle/anvil with entity @s
$execute if block ~ ~ ~ #ts_stick:anvil[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".anvil{recent_state:"east"} run return run \
    function ts_stick:process/data_cycle/anvil with entity @s
$execute if block ~ ~ ~ #ts_stick:anvil[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".anvil{recent_state:"west"} run return run \
    function ts_stick:process/data_cycle/anvil with entity @s
$execute if block ~ ~ ~ #ts_stick:anvil[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".anvil{recent_state:"south"} run return run \
    function ts_stick:process/data_cycle/anvil with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".anvil.facing set from storage ts_stick:blockstatev4 players."$(UUID)".anvil.recent_state

$function ts_stick:process/set_block/anvil with storage ts_stick:blockstatev4 players."$(UUID)".anvil
