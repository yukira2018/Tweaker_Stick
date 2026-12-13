execute unless score @s ts_panebars matches 1.. run scoreboard players set @s ts_panebars 1

#get_data
$execute if block ~ ~ ~ #ts_stick:ts_panebars[east=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.east set value "true"
$execute if block ~ ~ ~ #ts_stick:ts_panebars[east=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.east set value "false"

$execute if block ~ ~ ~ #ts_stick:ts_panebars[west=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.west set value "true"
$execute if block ~ ~ ~ #ts_stick:ts_panebars[west=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.west set value "false"

$execute if block ~ ~ ~ #ts_stick:ts_panebars[north=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.north set value "true"
$execute if block ~ ~ ~ #ts_stick:ts_panebars[north=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.north set value "false"

$execute if block ~ ~ ~ #ts_stick:ts_panebars[south=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.south set value "true"
$execute if block ~ ~ ~ #ts_stick:ts_panebars[south=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.south set value "false"

$execute if block ~ ~ ~ #ts_stick:ts_panebars[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.waterlogged set value "true"
$execute if block ~ ~ ~ #ts_stick:ts_panebars[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.waterlogged set value "false"

#data_cycle

$execute if entity @s[scores={ts_panebars=1}] if block ~ ~ ~ #ts_stick:ts_panebars[west=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.west set value "false"
$execute if entity @s[scores={ts_panebars=1}] if block ~ ~ ~ #ts_stick:ts_panebars[west=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.west set value "true"

$execute if entity @s[scores={ts_panebars=2}] if block ~ ~ ~ #ts_stick:ts_panebars[east=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.east set value "false"
$execute if entity @s[scores={ts_panebars=2}] if block ~ ~ ~ #ts_stick:ts_panebars[east=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.east set value "true"

$execute if entity @s[scores={ts_panebars=3}] if block ~ ~ ~ #ts_stick:ts_panebars[north=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.north set value "false"
$execute if entity @s[scores={ts_panebars=3}] if block ~ ~ ~ #ts_stick:ts_panebars[north=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.north set value "true"

$execute if entity @s[scores={ts_panebars=4}] if block ~ ~ ~ #ts_stick:ts_panebars[south=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.south set value "false"
$execute if entity @s[scores={ts_panebars=4}] if block ~ ~ ~ #ts_stick:ts_panebars[south=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".panebars.south set value "true"

$function ts_stick:process/set_block/panebars with storage ts_stick:blockstatev4 players."$(UUID)".panebars