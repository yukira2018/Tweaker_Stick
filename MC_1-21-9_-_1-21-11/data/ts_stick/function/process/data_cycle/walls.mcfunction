$execute if entity @s[scores={ts_walls=1}] if block ~ ~ ~ #ts_stick:ts_walls[west=none] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.west set value low
$execute if entity @s[scores={ts_walls=1}] if block ~ ~ ~ #ts_stick:ts_walls[west=low] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.west set value tall
$execute if entity @s[scores={ts_walls=1}] if block ~ ~ ~ #ts_stick:ts_walls[west=tall] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.west set value none

$execute if entity @s[scores={ts_walls=2}] if block ~ ~ ~ #ts_stick:ts_walls[east=none] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.east set value low
$execute if entity @s[scores={ts_walls=2}] if block ~ ~ ~ #ts_stick:ts_walls[east=low] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.east set value tall
$execute if entity @s[scores={ts_walls=2}] if block ~ ~ ~ #ts_stick:ts_walls[east=tall] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.east set value none

$execute if entity @s[scores={ts_walls=3}] if block ~ ~ ~ #ts_stick:ts_walls[north=none] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.north set value low
$execute if entity @s[scores={ts_walls=3}] if block ~ ~ ~ #ts_stick:ts_walls[north=low] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.north set value tall
$execute if entity @s[scores={ts_walls=3}] if block ~ ~ ~ #ts_stick:ts_walls[north=tall] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.north set value none

$execute if entity @s[scores={ts_walls=4}] if block ~ ~ ~ #ts_stick:ts_walls[south=none] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.south set value low
$execute if entity @s[scores={ts_walls=4}] if block ~ ~ ~ #ts_stick:ts_walls[south=low] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.south set value tall
$execute if entity @s[scores={ts_walls=4}] if block ~ ~ ~ #ts_stick:ts_walls[south=tall] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.south set value none

#history
$execute if entity @s[scores={ts_walls=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.recent_state_west set from storage ts_stick:blockstatev4 players."$(UUID)".walls.west
$execute if entity @s[scores={ts_walls=2}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.recent_state_east set from storage ts_stick:blockstatev4 players."$(UUID)".walls.east
$execute if entity @s[scores={ts_walls=3}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.recent_state_north set from storage ts_stick:blockstatev4 players."$(UUID)".walls.north
$execute if entity @s[scores={ts_walls=4}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".walls.recent_state_south set from storage ts_stick:blockstatev4 players."$(UUID)".walls.south

$function ts_stick:process/set_block/walls with storage ts_stick:blockstatev4 players."$(UUID)".walls