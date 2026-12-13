execute unless score @s ts_pumkin matches 1.. run scoreboard players set @s ts_pumkin 1

$execute if block ~ ~ ~ #ts_stick:ts_attached_stem[facing=north] run data modify storage ts_stick:blockstatev3 players."$(UUID)".pumpkin.facing set value north
$execute if block ~ ~ ~ #ts_stick:ts_attached_stem[facing=south] run data modify storage ts_stick:blockstatev3 players."$(UUID)".pumpkin.facing set value south
$execute if block ~ ~ ~ #ts_stick:ts_attached_stem[facing=west] run data modify storage ts_stick:blockstatev3 players."$(UUID)".pumpkin.facing set value west
$execute if block ~ ~ ~ #ts_stick:ts_attached_stem[facing=east] run data modify storage ts_stick:blockstatev3 players."$(UUID)".pumpkin.facing set value east

$execute if block ~ ~ ~ #ts_stick:ts_attached_stem unless data storage ts_stick:blockstatev3 players."$(UUID)".pumpkin.recent_state run data modify storage ts_stick:blockstatev3 players."$(UUID)".pumpkin.recent_state set from storage ts_stick:blockstatev3 players."$(UUID)".pumpkin.facing

$execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ #ts_stick:ts_attached_stem[facing=north] if data storage ts_stick:blockstatev3 players."$(UUID)".pumpkin{recent_state:"north"} run return run \
    function ts_stick:process/data_cycle/attached_stem with entity @s
$execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ #ts_stick:ts_attached_stem[facing=south] if data storage ts_stick:blockstatev3 players."$(UUID)".pumpkin{recent_state:"south"} run return run \
    function ts_stick:process/data_cycle/attached_stem with entity @s
$execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ #ts_stick:ts_attached_stem[facing=west] if data storage ts_stick:blockstatev3 players."$(UUID)".pumpkin{recent_state:"west"} run return run \
    function ts_stick:process/data_cycle/attached_stem with entity @s
$execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ #ts_stick:ts_attached_stem[facing=east] if data storage ts_stick:blockstatev3 players."$(UUID)".pumpkin{recent_state:"east"} run return run \
    function ts_stick:process/data_cycle/attached_stem with entity @s

$execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ minecraft:pumpkin_stem[age=7] run data modify storage ts_stick:blockstatev3 players."$(UUID)".pumpkin.is_stem set value "minecraft:attached_pumpkin_stem"
$execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ minecraft:melon_stem[age=7] run data modify storage ts_stick:blockstatev3 players."$(UUID)".pumpkin.is_steam set value "minecraft:attached_melon_stem"

$execute if entity @s[scores={ts_pumkin=1}] if block ~ ~ ~ minecraft:pumpkin_stem[age=7] run data modify storage ts_stick:blockstatev3 players."$(UUID)".pumpkin.is_stem set value "minecraft:attached_pumpkin_stem"
$execute if entity @s[scores={ts_pumkin=1}] if block ~ ~ ~ minecraft:attached_pumpkin_stem run data modify storage ts_stick:blockstatev3 players."$(UUID)".pumpkin.is_stem set value "minecraft:pumpkin_stem[age=7]"

$execute if entity @s[scores={ts_pumkin=1}] if block ~ ~ ~ minecraft:melon_stem[age=7] run data modify storage ts_stick:blockstatev3 players."$(UUID)".pumpkin.is_steam set value "minecraft:attached_melon_stem"
$execute if entity @s[scores={ts_pumkin=1}] if block ~ ~ ~ minecraft:attached_melon_stem run data modify storage ts_stick:blockstatev3 players."$(UUID)".pumpkin.is_stem set value "minecraft:melon_stem[age=7]"

$execute if entity @s[scores={ts_pumkin=2}] run data modify storage ts_stick:blockstatev3 players."$(UUID)".pumpkin.facing set from storage ts_stick:blockstatev3 players."$(UUID)".pumpkin.recent_state

$execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ #ts_stick:ts_stem run return run function ts_stick:process/set_block/stem with storage ts_stick:blockstatev3 players."$(UUID)".pumpkin
$execute if entity @s[scores={ts_pumkin=2}] run return run function ts_stick:process/set_block/attached_stem with storage ts_stick:blockstatev3 players."$(UUID)".pumpkin
$execute if entity @s[scores={ts_pumkin=1}] run return run function ts_stick:process/set_block/stem with storage ts_stick:blockstatev3 players."$(UUID)".pumpkin