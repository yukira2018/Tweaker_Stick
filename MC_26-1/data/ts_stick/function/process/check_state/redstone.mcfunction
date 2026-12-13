execute unless score @s ts_redstone matches 1.. run scoreboard players add @s ts_redstone 1

function ts_stick:process/block_states/east with entity @s
function ts_stick:process/block_states/north with entity @s
function ts_stick:process/block_states/south with entity @s
function ts_stick:process/block_states/west with entity @s
function ts_stick:process/block_states/power with entity @s



$data modify storage ts_stick:pack_data players."$(UUID)".redstone.east set from storage ts_stick:pack_data players."$(UUID)".temp.east
$data modify storage ts_stick:pack_data players."$(UUID)".redstone.north set from storage ts_stick:pack_data players."$(UUID)".temp.north
$data modify storage ts_stick:pack_data players."$(UUID)".redstone.south set from storage ts_stick:pack_data players."$(UUID)".temp.south
$data modify storage ts_stick:pack_data players."$(UUID)".redstone.west set from storage ts_stick:pack_data players."$(UUID)".temp.west
$data modify storage ts_stick:pack_data players."$(UUID)".redstone.power set from storage ts_stick:pack_data players."$(UUID)".temp.power


#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp


$execute unless data storage ts_stick:pack_data players."$(UUID)".redstone.recent_state_east run \
    data modify storage ts_stick:pack_data players."$(UUID)".redstone.recent_state_east set from storage ts_stick:pack_data players."$(UUID)".temp.east


#execute if score @s ts_redstone matches 1 if block ~ ~ ~ minecraft:redstone_wire[east=none] \
    if data storage ts_stick:pack_data players."$(UUID)".redstone{}









$data modify storage ts_stick:pack_data players."$(UUID)".redstone.facing set from storage ts_stick:pack_data players."$(UUID)".redstone.recent_state_facing

$function ts_stick:process/set_block/redstone with storage ts_stick:pack_data players."$(UUID)".redstone



