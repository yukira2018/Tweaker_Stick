$execute if block ~ ~ ~ #ts_stick:ts_furnace[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".furnace.facing set value east
$execute if block ~ ~ ~ #ts_stick:ts_furnace[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".furnace.facing set value west
$execute if block ~ ~ ~ #ts_stick:ts_furnace[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".furnace.facing set value south
$execute if block ~ ~ ~ #ts_stick:ts_furnace[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".furnace.facing set value north

#history
$data modify storage ts_stick:blockstatev4 players."$(UUID)".furnace.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".furnace.facing

$function ts_stick:process/set_block/furnace with storage ts_stick:blockstatev4 players."$(UUID)".furnace