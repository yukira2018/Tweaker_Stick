$execute if block ~ ~ ~ minecraft:stonecutter[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stonecutter.facing set value "east"
$execute if block ~ ~ ~ minecraft:stonecutter[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stonecutter.facing set value "west"
$execute if block ~ ~ ~ minecraft:stonecutter[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stonecutter.facing set value "south"
$execute if block ~ ~ ~ minecraft:stonecutter[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stonecutter.facing set value "north"

$data modify storage ts_stick:blockstatev4 players."$(UUID)".stonecutter.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".stonecutter.facing

$function ts_stick:process/set_block/stonecutter with storage ts_stick:blockstatev4 players."$(UUID)".stonecutter

