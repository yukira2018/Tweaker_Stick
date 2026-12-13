execute unless score @s ts_stairs matches 1.. run scoreboard players set @s ts_stairs 1

#get_data
$execute if block ~ ~ ~ #ts_stick:ts_stairs[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.facing set value east
$execute if block ~ ~ ~ #ts_stick:ts_stairs[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.facing set value west
$execute if block ~ ~ ~ #ts_stick:ts_stairs[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.facing set value north
$execute if block ~ ~ ~ #ts_stick:ts_stairs[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.facing set value south

$execute if block ~ ~ ~ #ts_stick:ts_stairs[shape=inner_left] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.shape set value inner_left
$execute if block ~ ~ ~ #ts_stick:ts_stairs[shape=inner_right] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.shape set value inner_right
$execute if block ~ ~ ~ #ts_stick:ts_stairs[shape=outer_left] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.shape set value outer_left
$execute if block ~ ~ ~ #ts_stick:ts_stairs[shape=outer_right] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.shape set value outer_right
$execute if block ~ ~ ~ #ts_stick:ts_stairs[shape=straight] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.shape set value straight

$execute if block ~ ~ ~ #ts_stick:ts_stairs[half=bottom] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.half set value bottom
$execute if block ~ ~ ~ #ts_stick:ts_stairs[half=top] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.half set value top

$execute if block ~ ~ ~ #ts_stick:ts_stairs[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.waterlogged set value "false"
$execute if block ~ ~ ~ #ts_stick:ts_stairs[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.waterlogged set value "true"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".stairs.recent_state_facing run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".stairs.facing
$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".stairs.recent_state_shape run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.recent_state_shape set from storage ts_stick:blockstatev4 players."$(UUID)".stairs.shape


#checked if Block state match with "recent_state" data, if match then run data cycle
$execute if entity @s[scores={ts_stairs=1}] if block ~ ~ ~ #ts_stick:ts_stairs[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".stairs{recent_state_facing:"east"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s
$execute if entity @s[scores={ts_stairs=1}] if block ~ ~ ~ #ts_stick:ts_stairs[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".stairs{recent_state_facing:"west"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s
$execute if entity @s[scores={ts_stairs=1}] if block ~ ~ ~ #ts_stick:ts_stairs[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".stairs{recent_state_facing:"north"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s
$execute if entity @s[scores={ts_stairs=1}] if block ~ ~ ~ #ts_stick:ts_stairs[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".stairs{recent_state_facing:"south"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s

$execute if entity @s[scores={ts_stairs=2}] if block ~ ~ ~ #ts_stick:ts_stairs[shape=inner_left] if data storage ts_stick:blockstatev4 players."$(UUID)".stairs{recent_state_shape:"inner_left"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s
$execute if entity @s[scores={ts_stairs=2}] if block ~ ~ ~ #ts_stick:ts_stairs[shape=inner_right] if data storage ts_stick:blockstatev4 players."$(UUID)".stairs{recent_state_shape:"inner_right"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s
$execute if entity @s[scores={ts_stairs=2}] if block ~ ~ ~ #ts_stick:ts_stairs[shape=outer_left] if data storage ts_stick:blockstatev4 players."$(UUID)".stairs{recent_state_shape:"outer_left"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s
$execute if entity @s[scores={ts_stairs=2}] if block ~ ~ ~ #ts_stick:ts_stairs[shape=outer_right] if data storage ts_stick:blockstatev4 players."$(UUID)".stairs{recent_state_shape:"outer_right"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s
$execute if entity @s[scores={ts_stairs=2}] if block ~ ~ ~ #ts_stick:ts_stairs[shape=straight] if data storage ts_stick:blockstatev4 players."$(UUID)".stairs{recent_state_shape:"straight"} run return run \
    function ts_stick:process/data_cycle/stairs with entity @s

$execute if entity @s[scores={ts_stairs=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.facing set from storage ts_stick:blockstatev4 players."$(UUID)".stairs.recent_state_facing
$execute if entity @s[scores={ts_stairs=2}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.shape set from storage ts_stick:blockstatev4 players."$(UUID)".stairs.recent_state_shape

$execute if entity @s[scores={ts_stairs=3}] if block ~ ~ ~ #ts_stick:ts_stairs[half=bottom] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.half set value top
$execute if entity @s[scores={ts_stairs=3}] if block ~ ~ ~ #ts_stick:ts_stairs[half=top] run data modify storage ts_stick:blockstatev4 players."$(UUID)".stairs.half set value bottom


$function ts_stick:process/set_block/stairs with storage ts_stick:blockstatev4 players."$(UUID)".stairs