$execute if block ~ ~ ~ minecraft:dispenser[facing=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.facing set value down
$execute if block ~ ~ ~ minecraft:dispenser[facing=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.facing set value north
$execute if block ~ ~ ~ minecraft:dispenser[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.facing set value east
$execute if block ~ ~ ~ minecraft:dispenser[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.facing set value south
$execute if block ~ ~ ~ minecraft:dispenser[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.facing set value west
$execute if block ~ ~ ~ minecraft:dispenser[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.facing set value up

$data modify storage ts_stick:blockstatev4 players."$(UUID)".dispenser.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".dispenser.facing

$function ts_stick:process/set_block/dispenser with storage ts_stick:blockstatev4 players."$(UUID)".dispenser