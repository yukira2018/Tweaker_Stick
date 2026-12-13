function ts_stick:process/block_states/distance with entity @s
function ts_stick:process/block_states/waterlogged with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".scaffolding.distance set from storage ts_stick:pack_data players."$(UUID)".temp.distance
$data modify storage ts_stick:pack_data players."$(UUID)".scaffolding.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute if block ~ ~ ~ minecraft:scaffolding[bottom=true] run data modify storage ts_stick:pack_data players."$(UUID)".scaffolding.bottom set value "false"
$execute if block ~ ~ ~ minecraft:scaffolding[bottom=false] run data modify storage ts_stick:pack_data players."$(UUID)".scaffolding.bottom set value "true"


$function ts_stick:process/set_block/scaffolding with storage ts_stick:pack_data players."$(UUID)".scaffolding