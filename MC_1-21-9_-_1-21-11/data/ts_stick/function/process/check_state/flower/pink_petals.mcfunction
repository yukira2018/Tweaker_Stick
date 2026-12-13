$execute if block ~ ~ ~ minecraft:pink_petals[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.facing set value "north"
$execute if block ~ ~ ~ minecraft:pink_petals[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.facing set value "east"
$execute if block ~ ~ ~ minecraft:pink_petals[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.facing set value "west"
$execute if block ~ ~ ~ minecraft:pink_petals[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.facing set value "south"

$execute if block ~ ~ ~ minecraft:pink_petals[flower_amount=1] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.flower_amount set value "1"
$execute if block ~ ~ ~ minecraft:pink_petals[flower_amount=2] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.flower_amount set value "2"
$execute if block ~ ~ ~ minecraft:pink_petals[flower_amount=3] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.flower_amount set value "3"
$execute if block ~ ~ ~ minecraft:pink_petals[flower_amount=4] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.flower_amount set value "4"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.facing

$execute if block ~ ~ ~ minecraft:pink_petals[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".pink_petals{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/flower/pink_petals with entity @s

$execute if block ~ ~ ~ minecraft:pink_petals[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".pink_petals{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/flower/pink_petals with entity @s

$execute if block ~ ~ ~ minecraft:pink_petals[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".pink_petals{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/flower/pink_petals with entity @s

$execute if block ~ ~ ~ minecraft:pink_petals[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".pink_petals{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/flower/pink_petals with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.facing set from storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.recent_state_facing

$function ts_stick:process/set_block/flower/pink_petals with storage ts_stick:blockstatev4 players."$(UUID)".pink_petals