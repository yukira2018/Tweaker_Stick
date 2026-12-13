$execute if block ~ ~ ~ minecraft:ice_crystal[facing=up] run data modify storage ts_stick:pack_data players."$(UUID)".ice_crystal.facing set value down
$execute if block ~ ~ ~ minecraft:ice_crystal[facing=down] run data modify storage ts_stick:pack_data players."$(UUID)".ice_crystal.facing set value north
$execute if block ~ ~ ~ minecraft:ice_crystal[facing=north] run data modify storage ts_stick:pack_data players."$(UUID)".ice_crystal.facing set value east
$execute if block ~ ~ ~ minecraft:ice_crystal[facing=east] run data modify storage ts_stick:pack_data players."$(UUID)".ice_crystal.facing set value south
$execute if block ~ ~ ~ minecraft:ice_crystal[facing=south] run data modify storage ts_stick:pack_data players."$(UUID)".ice_crystal.facing set value west
$execute if block ~ ~ ~ minecraft:ice_crystal[facing=west] run data modify storage ts_stick:pack_data players."$(UUID)".ice_crystal.facing set value up

#history
$data modify storage ts_stick:pack_data players."$(UUID)".ice_crystal.recent_state set from storage ts_stick:pack_data players."$(UUID)".ice_crystal.facing

$function ts_stick:process/set_block/ice_crystal with storage ts_stick:pack_data players."$(UUID)".ice_crystal
