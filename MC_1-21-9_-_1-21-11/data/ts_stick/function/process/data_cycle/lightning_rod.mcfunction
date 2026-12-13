$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.facing set value down
$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.facing set value north
$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.facing set value east
$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.facing set value south
$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.facing set value west
$execute if block ~ ~ ~ #ts_stick:lightningrod[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.facing set value up

#set recent_state
$data modify storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod.facing

$function ts_stick:process/set_block/lightning_rod with storage ts_stick:blockstatev4 players."$(UUID)".lightning_rod