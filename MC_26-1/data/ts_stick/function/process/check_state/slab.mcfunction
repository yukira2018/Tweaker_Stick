execute if block ~ ~ ~ #minecraft:slabs[type=double] run return run title @s actionbar "ERROR: Can't modify DOUBLE slab blockstate"

function ts_stick:process/block_id with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".slabs.id set from storage ts_stick:pack_data players."$(UUID)".temp.id

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute if block ~ ~ ~ #minecraft:slabs[type=top] run data modify storage ts_stick:pack_data players."$(UUID)".slabs.type set value bottom
$execute if block ~ ~ ~ #minecraft:slabs[type=bottom] run data modify storage ts_stick:pack_data players."$(UUID)".slabs.type set value top
$execute if block ~ ~ ~ #minecraft:slabs[waterlogged=true] run data modify storage ts_stick:pack_data players."$(UUID)".slabs.waterlogged set value "true"
$execute if block ~ ~ ~ #minecraft:slabs[waterlogged=false] run data modify storage ts_stick:pack_data players."$(UUID)".slabs.waterlogged set value "false"

$function ts_stick:process/set_block/slab with storage ts_stick:pack_data players."$(UUID)".slabs