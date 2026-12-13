$execute if block ~ ~ ~ minecraft:light_gray_glazed_terracotta[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".light_gray_glazed_terracotta.facing set value north
$execute if block ~ ~ ~ minecraft:light_gray_glazed_terracotta[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".light_gray_glazed_terracotta.facing set value south
$execute if block ~ ~ ~ minecraft:light_gray_glazed_terracotta[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".light_gray_glazed_terracotta.facing set value west
$execute if block ~ ~ ~ minecraft:light_gray_glazed_terracotta[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".light_gray_glazed_terracotta.facing set value east

$data modify storage ts_stick:blockstatev4 players."$(UUID)".light_gray_glazed_terracotta.id set value "minecraft:light_gray_glazed_terracotta"