$execute if block ~ ~ ~ #ts_stick:anvil[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".anvil.facing set value east
$execute if block ~ ~ ~ #ts_stick:anvil[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".anvil.facing set value west
$execute if block ~ ~ ~ #ts_stick:anvil[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".anvil.facing set value south
$execute if block ~ ~ ~ #ts_stick:anvil[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".anvil.facing set value north

$data modify storage ts_stick:blockstatev4 players."$(UUID)".anvil.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".anvil.facing

$function ts_stick:process/set_block/anvil with storage ts_stick:blockstatev4 players."$(UUID)".anvil