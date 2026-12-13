$execute if entity @s[scores={ts_shelf=1}] if block ~ ~ ~ #ts_stick:wooden_shelves[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.facing set value east
$execute if entity @s[scores={ts_shelf=1}] if block ~ ~ ~ #ts_stick:wooden_shelves[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.facing set value west
$execute if entity @s[scores={ts_shelf=1}] if block ~ ~ ~ #ts_stick:wooden_shelves[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.facing set value south
$execute if entity @s[scores={ts_shelf=1}] if block ~ ~ ~ #ts_stick:wooden_shelves[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.facing set value north

$execute if entity @s[scores={ts_shelf=4}] if block ~ ~ ~ #ts_stick:wooden_shelves[side_chain=unconnected] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.side_chain set value left
$execute if entity @s[scores={ts_shelf=4}] if block ~ ~ ~ #ts_stick:wooden_shelves[side_chain=left] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.side_chain set value center
$execute if entity @s[scores={ts_shelf=4}] if block ~ ~ ~ #ts_stick:wooden_shelves[side_chain=center] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.side_chain set value right
$execute if entity @s[scores={ts_shelf=4}] if block ~ ~ ~ #ts_stick:wooden_shelves[side_chain=right] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.side_chain set value unconnected

$execute if entity @s[scores={ts_shelf=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".shelf.facing
$execute if entity @s[scores={ts_shelf=4}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".shelf.recent_state_side_chain set from storage ts_stick:blockstatev4 players."$(UUID)".shelf.side_chain

$function ts_stick:process/set_block/shelf with storage ts_stick:blockstatev4 players."$(UUID)".shelf
