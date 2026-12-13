
$execute if block ~ ~ ~ minecraft:comparator[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".comparator.facing set value "east"
$execute if block ~ ~ ~ minecraft:comparator[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".comparator.facing set value "west"
$execute if block ~ ~ ~ minecraft:comparator[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".comparator.facing set value "south"
$execute if block ~ ~ ~ minecraft:comparator[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".comparator.facing set value "north"

#history
$data modify storage ts_stick:blockstatev4 players."$(UUID)".comparator.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".comparator.facing

$function ts_stick:process/set_block/comparator with storage ts_stick:blockstatev4 players."$(UUID)".comparator

