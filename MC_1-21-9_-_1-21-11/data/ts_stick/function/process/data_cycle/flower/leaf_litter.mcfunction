$execute if block ~ ~ ~ minecraft:leaf_litter[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.facing set value "east"
$execute if block ~ ~ ~ minecraft:leaf_litter[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.facing set value "west"
$execute if block ~ ~ ~ minecraft:leaf_litter[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.facing set value "south"
$execute if block ~ ~ ~ minecraft:leaf_litter[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.facing set value "north"

$data modify storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter.facing

$function ts_stick:process/set_block/flower/leaf_litter with storage ts_stick:blockstatev4 players."$(UUID)".leaf_litter
