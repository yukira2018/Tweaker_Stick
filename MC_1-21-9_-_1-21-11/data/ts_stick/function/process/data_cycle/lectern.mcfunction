$execute if block ~ ~ ~ minecraft:lectern[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lectern.facing set value "east"
$execute if block ~ ~ ~ minecraft:lectern[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lectern.facing set value "west"
$execute if block ~ ~ ~ minecraft:lectern[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lectern.facing set value "south"
$execute if block ~ ~ ~ minecraft:lectern[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lectern.facing set value "north"

$data modify storage ts_stick:blockstatev4 players."$(UUID)".lectern.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".lectern.facing

$function ts_stick:process/set_block/lectern with storage ts_stick:blockstatev4 players."$(UUID)".lectern