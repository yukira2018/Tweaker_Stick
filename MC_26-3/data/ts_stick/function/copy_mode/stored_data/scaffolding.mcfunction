

$execute if block ~ ~ ~ minecraft:scaffolding[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".scaffolding.waterlogged set value "false"
$execute if block ~ ~ ~ minecraft:scaffolding[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".scaffolding.waterlogged set value "true"
$execute if block ~ ~ ~ minecraft:scaffolding[bottom=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".scaffolding.bottom set value "false"
$execute if block ~ ~ ~ minecraft:scaffolding[bottom=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".scaffolding.bottom set value "true"


$function ts_stick:process/set_block/scaffolding with storage ts_stick:blockstatev4 players."$(UUID)".scaffolding