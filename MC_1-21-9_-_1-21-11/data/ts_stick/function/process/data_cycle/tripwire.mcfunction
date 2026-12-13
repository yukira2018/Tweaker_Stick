$execute if block ~ ~ ~ minecraft:tripwire_hook[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.facing set value east
$execute if block ~ ~ ~ minecraft:tripwire_hook[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.facing set value west
$execute if block ~ ~ ~ minecraft:tripwire_hook[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.facing set value south
$execute if block ~ ~ ~ minecraft:tripwire_hook[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.facing set value north

$data modify storage ts_stick:blockstatev4 players."$(UUID)".tripwire.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".tripwire.facing

$function ts_stick:process/set_block/tripwire with storage ts_stick:blockstatev4 players."$(UUID)".tripwire