$execute if block ~ ~ ~ minecraft:decorated_pot[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.facing set value north
$execute if block ~ ~ ~ minecraft:decorated_pot[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.facing set value east
$execute if block ~ ~ ~ minecraft:decorated_pot[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.facing set value west
$execute if block ~ ~ ~ minecraft:decorated_pot[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.facing set value south

$execute if block ~ ~ ~ minecraft:decorated_pot[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.waterlogged set value "false"
$execute if block ~ ~ ~ minecraft:decorated_pot[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.waterlogged set value "true"

$execute if block ~ ~ ~ minecraft:decorated_pot[cracked=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.cracked set value "false"
$execute if block ~ ~ ~ minecraft:decorated_pot[cracked=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.cracked set value "true"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.recent_state run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.facing

$execute if block ~ ~ ~ minecraft:decorated_pot[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot{recent_state:"north"} run return run \
    function ts_stick:process/data_cycle/deco_pot with entity @s
$execute if block ~ ~ ~ minecraft:decorated_pot[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot{recent_state:"east"} run return run \
    function ts_stick:process/data_cycle/deco_pot with entity @s
$execute if block ~ ~ ~ minecraft:decorated_pot[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot{recent_state:"west"} run return run \
    function ts_stick:process/data_cycle/deco_pot with entity @s
$execute if block ~ ~ ~ minecraft:decorated_pot[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot{recent_state:"south"} run return run \
    function ts_stick:process/data_cycle/deco_pot with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.facing set from storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot.recent_state

$function ts_stick:process/set_block/deco_pot with storage ts_stick:blockstatev4 players."$(UUID)".decorated_pot


