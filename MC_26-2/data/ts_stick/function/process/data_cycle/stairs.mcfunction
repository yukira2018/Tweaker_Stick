$execute if entity @s[scores={ts_stairs=1}] if block ~ ~ ~ #minecraft:stairs[facing=north] run data modify storage ts_stick:pack_data players."$(UUID)".stairs.facing set value south
$execute if entity @s[scores={ts_stairs=1}] if block ~ ~ ~ #minecraft:stairs[facing=south] run data modify storage ts_stick:pack_data players."$(UUID)".stairs.facing set value west
$execute if entity @s[scores={ts_stairs=1}] if block ~ ~ ~ #minecraft:stairs[facing=west] run data modify storage ts_stick:pack_data players."$(UUID)".stairs.facing set value east
$execute if entity @s[scores={ts_stairs=1}] if block ~ ~ ~ #minecraft:stairs[facing=east] run data modify storage ts_stick:pack_data players."$(UUID)".stairs.facing set value north

$execute if entity @s[scores={ts_stairs=2}] if block ~ ~ ~ #minecraft:stairs[shape=straight] run data modify storage ts_stick:pack_data players."$(UUID)".stairs.shape set value inner_left
$execute if entity @s[scores={ts_stairs=2}] if block ~ ~ ~ #minecraft:stairs[shape=inner_left] run data modify storage ts_stick:pack_data players."$(UUID)".stairs.shape set value inner_right
$execute if entity @s[scores={ts_stairs=2}] if block ~ ~ ~ #minecraft:stairs[shape=inner_right] run data modify storage ts_stick:pack_data players."$(UUID)".stairs.shape set value outer_left
$execute if entity @s[scores={ts_stairs=2}] if block ~ ~ ~ #minecraft:stairs[shape=outer_left] run data modify storage ts_stick:pack_data players."$(UUID)".stairs.shape set value outer_right
$execute if entity @s[scores={ts_stairs=2}] if block ~ ~ ~ #minecraft:stairs[shape=outer_right] run data modify storage ts_stick:pack_data players."$(UUID)".stairs.shape set value straight


$execute if entity @s[scores={ts_stairs=1}] run data modify storage ts_stick:pack_data players."$(UUID)".stairs.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".stairs.facing
$execute if entity @s[scores={ts_stairs=2}] run data modify storage ts_stick:pack_data players."$(UUID)".stairs.recent_state_shape set from storage ts_stick:pack_data players."$(UUID)".stairs.shape

$function ts_stick:process/set_block/stairs with storage ts_stick:pack_data players."$(UUID)".stairs