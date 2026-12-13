$execute if score @s ts_pale_moss_carpet matches 2 if block ~ ~ ~ minecraft:pale_moss_carpet[east=none] run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.east set value low
$execute if score @s ts_pale_moss_carpet matches 2 if block ~ ~ ~ minecraft:pale_moss_carpet[east=low] run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.east set value tall
$execute if score @s ts_pale_moss_carpet matches 2 if block ~ ~ ~ minecraft:pale_moss_carpet[east=tall] run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.east set value none

$execute if score @s ts_pale_moss_carpet matches 3 if block ~ ~ ~ minecraft:pale_moss_carpet[north=none] run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.north set value low
$execute if score @s ts_pale_moss_carpet matches 3 if block ~ ~ ~ minecraft:pale_moss_carpet[north=low] run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.north set value tall
$execute if score @s ts_pale_moss_carpet matches 3 if block ~ ~ ~ minecraft:pale_moss_carpet[north=tall] run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.north set value none

$execute if score @s ts_pale_moss_carpet matches 4 if block ~ ~ ~ minecraft:pale_moss_carpet[south=none] run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.south set value low
$execute if score @s ts_pale_moss_carpet matches 4 if block ~ ~ ~ minecraft:pale_moss_carpet[south=low] run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.south set value tall
$execute if score @s ts_pale_moss_carpet matches 4 if block ~ ~ ~ minecraft:pale_moss_carpet[south=tall] run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.south set value none

$execute if score @s ts_pale_moss_carpet matches 5 if block ~ ~ ~ minecraft:pale_moss_carpet[west=none] run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.west set value low
$execute if score @s ts_pale_moss_carpet matches 5 if block ~ ~ ~ minecraft:pale_moss_carpet[west=low] run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.west set value tall
$execute if score @s ts_pale_moss_carpet matches 5 if block ~ ~ ~ minecraft:pale_moss_carpet[west=tall] run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.west set value none

$execute if score @s ts_pale_moss_carpet matches 2 run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.recent_state_east set from storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.east
$execute if score @s ts_pale_moss_carpet matches 3 run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.recent_state_north set from storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.north
$execute if score @s ts_pale_moss_carpet matches 4 run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.recent_state_south set from storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.south
$execute if score @s ts_pale_moss_carpet matches 5 run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.recent_state_west set from storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet.west

$function ts_stick:process/set_block/pale_carpet with storage ts_stick:blockstatev4 players."$(UUID)".pale_moss_carpet