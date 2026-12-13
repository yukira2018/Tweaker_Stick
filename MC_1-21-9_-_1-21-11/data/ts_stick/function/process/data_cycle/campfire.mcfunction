$execute if block ~ ~ ~ #minecraft:campfires[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.facing set value "east"
$execute if block ~ ~ ~ #minecraft:campfires[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.facing set value "west"
$execute if block ~ ~ ~ #minecraft:campfires[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.facing set value "south"
$execute if block ~ ~ ~ #minecraft:campfires[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.facing set value "north"

$data modify storage ts_stick:blockstatev4 players."$(UUID)".campfire.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".campfire.facing

$function ts_stick:process/set_block/campfire with storage ts_stick:blockstatev4 players."$(UUID)".campfire

