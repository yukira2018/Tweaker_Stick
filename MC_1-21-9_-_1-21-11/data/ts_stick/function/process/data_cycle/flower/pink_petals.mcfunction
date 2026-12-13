$execute if block ~ ~ ~ minecraft:pink_petals[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.facing set value "east"
$execute if block ~ ~ ~ minecraft:pink_petals[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.facing set value "west"
$execute if block ~ ~ ~ minecraft:pink_petals[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.facing set value "south"
$execute if block ~ ~ ~ minecraft:pink_petals[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.facing set value "north"

$data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.facing

$function ts_stick:process/set_block/flower/pink_petals with storage ts_stick:blockstatev4 players."$(UUID)".pink_petals
