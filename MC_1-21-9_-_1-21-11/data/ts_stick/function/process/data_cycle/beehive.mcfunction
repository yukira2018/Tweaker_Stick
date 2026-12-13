$execute if block ~ ~ ~ #ts_stick:beehive[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.facing set value south
$execute if block ~ ~ ~ #ts_stick:beehive[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.facing set value west
$execute if block ~ ~ ~ #ts_stick:beehive[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.facing set value east
$execute if block ~ ~ ~ #ts_stick:beehive[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.facing set value north

$data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".beehive.facing

$function ts_stick:process/set_block/beehive with storage ts_stick:blockstatev4 players."$(UUID)".beehive
