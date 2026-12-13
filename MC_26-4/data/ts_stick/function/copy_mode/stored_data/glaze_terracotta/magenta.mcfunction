$execute if block ~ ~ ~ minecraft:magenta_glazed_terracotta[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".magenta_glazed_terracotta.facing set value north
$execute if block ~ ~ ~ minecraft:magenta_glazed_terracotta[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".magenta_glazed_terracotta.facing set value south
$execute if block ~ ~ ~ minecraft:magenta_glazed_terracotta[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".magenta_glazed_terracotta.facing set value west
$execute if block ~ ~ ~ minecraft:magenta_glazed_terracotta[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".magenta_glazed_terracotta.facing set value east

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".magenta_glazed_terracotta.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".magenta_glazed_terracotta.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".magenta_glazed_terracotta.facing

$function ts_stick:process/set_block/glaze_terracotta/magenta with storage ts_stick:blockstatev4 players."$(UUID)".magenta_glazed_terracotta