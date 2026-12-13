$execute if block ~ ~ ~ minecraft:light_blue_glazed_terracotta[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".light_blue_glazed_terracotta.facing set value north
$execute if block ~ ~ ~ minecraft:light_blue_glazed_terracotta[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".light_blue_glazed_terracotta.facing set value south
$execute if block ~ ~ ~ minecraft:light_blue_glazed_terracotta[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".light_blue_glazed_terracotta.facing set value west
$execute if block ~ ~ ~ minecraft:light_blue_glazed_terracotta[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".light_blue_glazed_terracotta.facing set value east

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".light_blue_glazed_terracotta.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".light_blue_glazed_terracotta.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".light_blue_glazed_terracotta.facing

$execute if block ~ ~ ~ minecraft:light_blue_glazed_terracotta[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".light_blue_glazed_terracotta{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/glaze_terracotta/light_blue with entity @s
$execute if block ~ ~ ~ minecraft:light_blue_glazed_terracotta[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".light_blue_glazed_terracotta{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/glaze_terracotta/light_blue with entity @s
$execute if block ~ ~ ~ minecraft:light_blue_glazed_terracotta[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".light_blue_glazed_terracotta{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/glaze_terracotta/light_blue with entity @s
$execute if block ~ ~ ~ minecraft:light_blue_glazed_terracotta[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".light_blue_glazed_terracotta{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/glaze_terracotta/light_blue with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".light_blue_glazed_terracotta.facing set from storage ts_stick:blockstatev4 players."$(UUID)".light_blue_glazed_terracotta.recent_state_facing

$function ts_stick:process/set_block/glaze_terracotta/light_blue with storage ts_stick:blockstatev4 players."$(UUID)".light_blue_glazed_terracotta