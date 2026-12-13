$execute if block ~ ~ ~ minecraft:decorated_pot[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.facing set value east
$execute if block ~ ~ ~ minecraft:decorated_pot[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.facing set value west
$execute if block ~ ~ ~ minecraft:decorated_pot[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.facing set value south
$execute if block ~ ~ ~ minecraft:decorated_pot[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.facing set value north

$data modify storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.facing

$function ts_stick:process/set_block/deco_pot with storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot
