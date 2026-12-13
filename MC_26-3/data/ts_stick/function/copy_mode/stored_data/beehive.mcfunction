$execute if block ~ ~ ~ #ts_stick:beehive[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.facing set value north
$execute if block ~ ~ ~ #ts_stick:beehive[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.facing set value south
$execute if block ~ ~ ~ #ts_stick:beehive[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.facing set value west
$execute if block ~ ~ ~ #ts_stick:beehive[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.facing set value east
$execute if block ~ ~ ~ #ts_stick:beehive[honey_level=0] run data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.honey_level set value 0
$execute if block ~ ~ ~ #ts_stick:beehive[honey_level=1] run data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.honey_level set value 1
$execute if block ~ ~ ~ #ts_stick:beehive[honey_level=2] run data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.honey_level set value 2
$execute if block ~ ~ ~ #ts_stick:beehive[honey_level=3] run data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.honey_level set value 3
$execute if block ~ ~ ~ #ts_stick:beehive[honey_level=4] run data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.honey_level set value 4
$execute if block ~ ~ ~ #ts_stick:beehive[honey_level=5] run data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.honey_level set value 5


$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".beehive.recent_state_facing run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".beehive.facing

$execute if block ~ ~ ~ #ts_stick:beehive[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".beehive{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/beehive with entity @s
$execute if block ~ ~ ~ #ts_stick:beehive[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".beehive{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/beehive with entity @s
$execute if block ~ ~ ~ #ts_stick:beehive[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".beehive{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/beehive with entity @s
$execute if block ~ ~ ~ #ts_stick:beehive[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".beehive{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/beehive with entity @s


$data modify storage ts_stick:blockstatev4 players."$(UUID)".beehive.facing set from storage ts_stick:blockstatev4 players."$(UUID)".beehive.recent_state_facing

$function ts_stick:process/set_block/beehive with storage ts_stick:blockstatev4 players."$(UUID)".beehive