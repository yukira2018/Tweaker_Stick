$execute if block ~ ~ ~ #minecraft:trapdoors[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.facing set value east
$execute if block ~ ~ ~ #minecraft:trapdoors[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.facing set value west
$execute if block ~ ~ ~ #minecraft:trapdoors[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.facing set value south
$execute if block ~ ~ ~ #minecraft:trapdoors[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.facing set value north

$data modify storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".trapdoors.facing

$function ts_stick:process/set_block/trapdoor with storage ts_stick:blockstatev4 players."$(UUID)".trapdoors
