$execute if block ~ ~ ~ minecraft:wildflowers[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.facing set value "east"
$execute if block ~ ~ ~ minecraft:wildflowers[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.facing set value "west"
$execute if block ~ ~ ~ minecraft:wildflowers[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.facing set value "south"
$execute if block ~ ~ ~ minecraft:wildflowers[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.facing set value "north"

$data modify storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".wildflowers.facing

$function ts_stick:process/set_block/flower/wildflowers with storage ts_stick:blockstatev4 players."$(UUID)".wildflowers
