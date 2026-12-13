$execute if block ~ ~ ~ minecraft:dropper[facing=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.facing set value down
$execute if block ~ ~ ~ minecraft:dropper[facing=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.facing set value north
$execute if block ~ ~ ~ minecraft:dropper[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.facing set value east
$execute if block ~ ~ ~ minecraft:dropper[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.facing set value south
$execute if block ~ ~ ~ minecraft:dropper[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.facing set value west
$execute if block ~ ~ ~ minecraft:dropper[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.facing set value up

$data modify storage ts_stick:blockstatev4 players."$(UUID)".dropper.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".dropper.facing

$function ts_stick:process/set_block/dropper with storage ts_stick:blockstatev4 players."$(UUID)".dropper