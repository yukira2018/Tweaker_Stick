$execute if entity @s[scores={ts_bell=1}] if block ~ ~ ~ minecraft:bell[attachment=floor] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.attachment set value ceiling
$execute if entity @s[scores={ts_bell=1}] if block ~ ~ ~ minecraft:bell[attachment=ceiling] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.attachment set value single_wall
$execute if entity @s[scores={ts_bell=1}] if block ~ ~ ~ minecraft:bell[attachment=single_wall] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.attachment set value double_wall
$execute if entity @s[scores={ts_bell=1}] if block ~ ~ ~ minecraft:bell[attachment=double_wall] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.attachment set value floor

$execute if entity @s[scores={ts_bell=2}] if block ~ ~ ~ minecraft:bell[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.facing set value south
$execute if entity @s[scores={ts_bell=2}] if block ~ ~ ~ minecraft:bell[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.facing set value west
$execute if entity @s[scores={ts_bell=2}] if block ~ ~ ~ minecraft:bell[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.facing set value east
$execute if entity @s[scores={ts_bell=2}] if block ~ ~ ~ minecraft:bell[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.facing set value north

#set recent state
$execute if entity @s[scores={ts_bell=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.recent_state_attachment set from storage ts_stick:blockstatev4 players."$(UUID)".bell.attachment
$execute if entity @s[scores={ts_bell=2}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bell.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".bell.facing

$function ts_stick:process/set_block/bell with storage ts_stick:blockstatev4 players."$(UUID)".bell