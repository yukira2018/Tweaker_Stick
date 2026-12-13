$execute if block ~ ~ ~ minecraft:crafter[orientation=south_up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value north_up
$execute if block ~ ~ ~ minecraft:crafter[orientation=north_up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value east_up
$execute if block ~ ~ ~ minecraft:crafter[orientation=east_up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value west_up
$execute if block ~ ~ ~ minecraft:crafter[orientation=west_up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value up_west
$execute if block ~ ~ ~ minecraft:crafter[orientation=up_west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value up_south
$execute if block ~ ~ ~ minecraft:crafter[orientation=up_south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value up_north
$execute if block ~ ~ ~ minecraft:crafter[orientation=up_north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value up_east
$execute if block ~ ~ ~ minecraft:crafter[orientation=up_east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value down_west
$execute if block ~ ~ ~ minecraft:crafter[orientation=down_west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value down_south
$execute if block ~ ~ ~ minecraft:crafter[orientation=down_south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value down_north
$execute if block ~ ~ ~ minecraft:crafter[orientation=down_north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value down_east
$execute if block ~ ~ ~ minecraft:crafter[orientation=down_east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation set value south_up

#history
$data modify storage ts_stick:blockstatev4 players."$(UUID)".crafter.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".crafter.orientation

$function ts_stick:process/set_block/crafter with storage ts_stick:blockstatev4 players."$(UUID)".crafter
