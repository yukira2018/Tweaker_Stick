$execute if block ~ ~ ~ minecraft:lectern[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lectern.facing set value "north"
$execute if block ~ ~ ~ minecraft:lectern[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lectern.facing set value "east"
$execute if block ~ ~ ~ minecraft:lectern[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lectern.facing set value "west"
$execute if block ~ ~ ~ minecraft:lectern[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lectern.facing set value "south"

$execute if block ~ ~ ~ minecraft:lectern[powered=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lectern.powered set value "true"
$execute if block ~ ~ ~ minecraft:lectern[powered=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lectern.powered set value "false"

$execute if block ~ ~ ~ minecraft:lectern[has_book=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lectern.has_book set value "false"
$execute if block ~ ~ ~ minecraft:lectern[has_book=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".lectern.has_book set value "true"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".lectern.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".lectern.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".lectern.facing

$execute if block ~ ~ ~ minecraft:lectern[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".lectern{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/lectern with entity @s
$execute if block ~ ~ ~ minecraft:lectern[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".lectern{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/lectern with entity @s
$execute if block ~ ~ ~ minecraft:lectern[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".lectern{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/lectern with entity @s
$execute if block ~ ~ ~ minecraft:lectern[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".lectern{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/lectern with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".lectern.facing set from storage ts_stick:blockstatev4 players."$(UUID)".lectern.recent_state_facing

$function ts_stick:process/set_block/lectern with storage ts_stick:blockstatev4 players."$(UUID)".lectern
