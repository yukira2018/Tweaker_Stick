$execute if score @s ts_grindstone matches 1 if block ~ ~ ~ minecraft:grindstone[face=floor] run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.face set value ceiling
$execute if score @s ts_grindstone matches 1 if block ~ ~ ~ minecraft:grindstone[face=ceiling] run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.face set value wall
$execute if score @s ts_grindstone matches 1 if block ~ ~ ~ minecraft:grindstone[face=wall] run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.face set value floor

$execute if score @s ts_grindstone matches 2 if block ~ ~ ~ minecraft:grindstone[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.facing set value east
$execute if score @s ts_grindstone matches 2 if block ~ ~ ~ minecraft:grindstone[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.facing set value west
$execute if score @s ts_grindstone matches 2 if block ~ ~ ~ minecraft:grindstone[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.facing set value south
$execute if score @s ts_grindstone matches 2 if block ~ ~ ~ minecraft:grindstone[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.facing set value north

$execute if score @s ts_grindstone matches 1 run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.recent_state_face set from storage ts_stick:blockstatev4 players."$(UUID)".grindstone.face
$execute if score @s ts_grindstone matches 2 run data modify storage ts_stick:blockstatev4 players."$(UUID)".grindstone.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".grindstone.facing

$function ts_stick:process/set_block/grindstone with storage ts_stick:blockstatev4 players."$(UUID)".grindstone
