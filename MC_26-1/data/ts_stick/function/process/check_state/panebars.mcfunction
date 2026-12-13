execute unless score @s ts_panebars matches 1.. run scoreboard players set @s ts_panebars 1

#get_data
function ts_stick:process/block_id with entity @s
function ts_stick:process/block_states/east with entity @s
function ts_stick:process/block_states/west with entity @s
function ts_stick:process/block_states/north with entity @s
function ts_stick:process/block_states/south with entity @s
function ts_stick:process/block_states/waterlogged with entity @s


$data modify storage ts_stick:pack_data players."$(UUID)".panebars.id set from storage ts_stick:pack_data players."$(UUID)".temp.id
$data modify storage ts_stick:pack_data players."$(UUID)".panebars.east set from storage ts_stick:pack_data players."$(UUID)".temp.east
$data modify storage ts_stick:pack_data players."$(UUID)".panebars.west set from storage ts_stick:pack_data players."$(UUID)".temp.west
$data modify storage ts_stick:pack_data players."$(UUID)".panebars.north set from storage ts_stick:pack_data players."$(UUID)".temp.north
$data modify storage ts_stick:pack_data players."$(UUID)".panebars.south set from storage ts_stick:pack_data players."$(UUID)".temp.south
$data modify storage ts_stick:pack_data players."$(UUID)".panebars.waterlogged set from storage ts_stick:pack_data players."$(UUID)".temp.waterlogged


#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

#data_cycle

$execute if entity @s[scores={ts_panebars=1}] if block ~ ~ ~ #ts_stick:ts_panebars[west=true] run data modify storage ts_stick:pack_data players."$(UUID)".panebars.west set value "false"
$execute if entity @s[scores={ts_panebars=1}] if block ~ ~ ~ #ts_stick:ts_panebars[west=false] run data modify storage ts_stick:pack_data players."$(UUID)".panebars.west set value "true"

$execute if entity @s[scores={ts_panebars=2}] if block ~ ~ ~ #ts_stick:ts_panebars[east=true] run data modify storage ts_stick:pack_data players."$(UUID)".panebars.east set value "false"
$execute if entity @s[scores={ts_panebars=2}] if block ~ ~ ~ #ts_stick:ts_panebars[east=false] run data modify storage ts_stick:pack_data players."$(UUID)".panebars.east set value "true"

$execute if entity @s[scores={ts_panebars=3}] if block ~ ~ ~ #ts_stick:ts_panebars[north=true] run data modify storage ts_stick:pack_data players."$(UUID)".panebars.north set value "false"
$execute if entity @s[scores={ts_panebars=3}] if block ~ ~ ~ #ts_stick:ts_panebars[north=false] run data modify storage ts_stick:pack_data players."$(UUID)".panebars.north set value "true"

$execute if entity @s[scores={ts_panebars=4}] if block ~ ~ ~ #ts_stick:ts_panebars[south=true] run data modify storage ts_stick:pack_data players."$(UUID)".panebars.south set value "false"
$execute if entity @s[scores={ts_panebars=4}] if block ~ ~ ~ #ts_stick:ts_panebars[south=false] run data modify storage ts_stick:pack_data players."$(UUID)".panebars.south set value "true"

$function ts_stick:process/set_block/panebars with storage ts_stick:pack_data players."$(UUID)".panebars