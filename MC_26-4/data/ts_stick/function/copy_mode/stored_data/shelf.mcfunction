execute unless score @s ts_shelf matches 1.. run scoreboard players set @s ts_shelf 1

$execute if entity @s[scores={ts_shelf=2}] if data block ~ ~ ~ {align_items_to_bottom:0b} run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.align_bottom set value 1b
$execute if entity @s[scores={ts_shelf=2}] if data block ~ ~ ~ {align_items_to_bottom:1b} run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.align_bottom set value 0b
$execute if entity @s[scores={ts_shelf=2}] run return run function ts_stick:process/set_block/shelf_data with storage ts_stick:blockstatev4 players."$(UUID)".shelf

#get_data
$execute if block ~ ~ ~ #ts_stick:wooden_shelves[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.facing set value north
$execute if block ~ ~ ~ #ts_stick:wooden_shelves[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.facing set value south
$execute if block ~ ~ ~ #ts_stick:wooden_shelves[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.facing set value east
$execute if block ~ ~ ~ #ts_stick:wooden_shelves[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.facing set value west
$execute if block ~ ~ ~ #ts_stick:wooden_shelves[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.facing set value west

$execute if block ~ ~ ~ #ts_stick:wooden_shelves[side_chain=unconnected] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.side_chain set value unconnected
$execute if block ~ ~ ~ #ts_stick:wooden_shelves[side_chain=left] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.side_chain set value left
$execute if block ~ ~ ~ #ts_stick:wooden_shelves[side_chain=center] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.side_chain set value center
$execute if block ~ ~ ~ #ts_stick:wooden_shelves[side_chain=right] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.side_chain set value right

$execute if block ~ ~ ~ #ts_stick:wooden_shelves[powered=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.powered set value "true"
$execute if block ~ ~ ~ #ts_stick:wooden_shelves[powered=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.powered set value "false"

$execute if block ~ ~ ~ #ts_stick:wooden_shelves[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.waterlogged set value "true"
$execute if block ~ ~ ~ #ts_stick:wooden_shelves[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.waterlogged set value "false"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".shelf.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".shelf.facing

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".shelf.recent_state_side_chain run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.recent_state_side_chain set from storage ts_stick:blockstatev4 players."$(UUID)".shelf.side_chain

$execute if entity @s[scores={ts_shelf=1}] if block ~ ~ ~ #ts_stick:wooden_shelves[facing=north] \
    if data storage ts_stick:blockstatev4 players."$(UUID)".shelf{recent_state_facing:"north"} run return run \
        function ts_stick:process/data_cycle/shelf with entity @s
$execute if entity @s[scores={ts_shelf=1}] if block ~ ~ ~ #ts_stick:wooden_shelves[facing=south] \
    if data storage ts_stick:blockstatev4 players."$(UUID)".shelf{recent_state_facing:"south"} run return run \
        function ts_stick:process/data_cycle/shelf with entity @s
$execute if entity @s[scores={ts_shelf=1}] if block ~ ~ ~ #ts_stick:wooden_shelves[facing=east] \
    if data storage ts_stick:blockstatev4 players."$(UUID)".shelf{recent_state_facing:"east"} run return run \
        function ts_stick:process/data_cycle/shelf with entity @s
$execute if entity @s[scores={ts_shelf=1}] if block ~ ~ ~ #ts_stick:wooden_shelves[facing=west] \
    if data storage ts_stick:blockstatev4 players."$(UUID)".shelf{recent_state_facing:"west"} run return run \
        function ts_stick:process/data_cycle/shelf with entity @s

$execute if entity @s[scores={ts_shelf=4}] if block ~ ~ ~ #ts_stick:wooden_shelves[side_chain=unconnected] \
    if data storage ts_stick:blockstatev4 players."$(UUID)".shelf{recent_state_side_chain:"unconnected"} run return run \
            function ts_stick:process/data_cycle/shelf with entity @s
$execute if entity @s[scores={ts_shelf=4}] if block ~ ~ ~ #ts_stick:wooden_shelves[side_chain=left] \
    if data storage ts_stick:blockstatev4 players."$(UUID)".shelf{recent_state_side_chain:"left"} run return run \
            function ts_stick:process/data_cycle/shelf with entity @s
$execute if entity @s[scores={ts_shelf=4}] if block ~ ~ ~ #ts_stick:wooden_shelves[side_chain=center] \
    if data storage ts_stick:blockstatev4 players."$(UUID)".shelf{recent_state_side_chain:"center"} run return run \
            function ts_stick:process/data_cycle/shelf with entity @s
$execute if entity @s[scores={ts_shelf=4}] if block ~ ~ ~ #ts_stick:wooden_shelves[side_chain=right] \
    if data storage ts_stick:blockstatev4 players."$(UUID)".shelf{recent_state_side_chain:"right"} run return run \
            function ts_stick:process/data_cycle/shelf with entity @s

$execute if entity @s[scores={ts_shelf=3}] if block ~ ~ ~ #ts_stick:wooden_shelves[powered=true] run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.powered set value "false"
$execute if entity @s[scores={ts_shelf=3}] if block ~ ~ ~ #ts_stick:wooden_shelves[powered=false] run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.powered set value "true"

$execute if entity @s[scores={ts_shelf=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.facing set from storage ts_stick:blockstatev4 players."$(UUID)".shelf.recent_state_facing
$execute if entity @s[scores={ts_shelf=4}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.side_chain set from storage ts_stick:blockstatev4 players."$(UUID)".shelf.recent_state_side_chain

$function ts_stick:process/set_block/shelf with storage ts_stick:blockstatev4 players."$(UUID)".shelf