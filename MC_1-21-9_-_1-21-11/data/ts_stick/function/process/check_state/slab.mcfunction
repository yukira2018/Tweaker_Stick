execute if block ~ ~ ~ #minecraft:slabs[type=double] run return run title @s actionbar "ERROR: Can't modify DOUBLE slab blockstate"

$execute if block ~ ~ ~ #minecraft:slabs[type=top] run data modify storage ts_stick:blockstatev4 players."$(UUID)".slabs.type set value bottom
$execute if block ~ ~ ~ #minecraft:slabs[type=bottom] run data modify storage ts_stick:blockstatev4 players."$(UUID)".slabs.type set value top
$execute if block ~ ~ ~ #minecraft:slabs[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".slabs.waterlogged set value "true"
$execute if block ~ ~ ~ #minecraft:slabs[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".slabs.waterlogged set value "false"

$function ts_stick:process/set_block/slab with storage ts_stick:blockstatev4 players."$(UUID)".slabs