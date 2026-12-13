$execute if block ~ ~ ~ #ts_stick:piston[facing=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".piston.facing set value down
$execute if block ~ ~ ~ #ts_stick:piston[facing=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".piston.facing set value north
$execute if block ~ ~ ~ #ts_stick:piston[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".piston.facing set value east
$execute if block ~ ~ ~ #ts_stick:piston[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".piston.facing set value west
$execute if block ~ ~ ~ #ts_stick:piston[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".piston.facing set value south
$execute if block ~ ~ ~ #ts_stick:piston[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".piston.facing set value up

$data modify storage ts_stick:blockstatev4 players."$(UUID)".piston.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".piston.facing

$function ts_stick:process/set_block/piston with storage ts_stick:blockstatev4 players."$(UUID)".piston