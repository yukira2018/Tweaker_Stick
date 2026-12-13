function ts_stick:process/block_states/facing with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".light_blue_glazed_terracotta.facing set from storage ts_stick:pack_data players."$(UUID)".temp.facing

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp

$execute unless data storage ts_stick:pack_data players."$(UUID)".light_blue_glazed_terracotta.recent_state_facing run \
    data modify storage ts_stick:pack_data players."$(UUID)".light_blue_glazed_terracotta.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".light_blue_glazed_terracotta.facing

$execute if block ~ ~ ~ minecraft:light_blue_glazed_terracotta[facing=north] if data storage ts_stick:pack_data players."$(UUID)".light_blue_glazed_terracotta{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/glaze_terracotta/light_blue with entity @s
$execute if block ~ ~ ~ minecraft:light_blue_glazed_terracotta[facing=south] if data storage ts_stick:pack_data players."$(UUID)".light_blue_glazed_terracotta{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/glaze_terracotta/light_blue with entity @s
$execute if block ~ ~ ~ minecraft:light_blue_glazed_terracotta[facing=west] if data storage ts_stick:pack_data players."$(UUID)".light_blue_glazed_terracotta{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/glaze_terracotta/light_blue with entity @s
$execute if block ~ ~ ~ minecraft:light_blue_glazed_terracotta[facing=east] if data storage ts_stick:pack_data players."$(UUID)".light_blue_glazed_terracotta{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/glaze_terracotta/light_blue with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".light_blue_glazed_terracotta.facing set from storage ts_stick:pack_data players."$(UUID)".light_blue_glazed_terracotta.recent_state_facing

$function ts_stick:process/set_block/glaze_terracotta/light_blue with storage ts_stick:pack_data players."$(UUID)".light_blue_glazed_terracotta