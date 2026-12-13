$execute if block ~ ~ ~ #minecraft:fence_gates[facing=north] run data modify storage ts_stick:pack_data players."$(UUID)".gates.facing set value east
$execute if block ~ ~ ~ #minecraft:fence_gates[facing=east] run data modify storage ts_stick:pack_data players."$(UUID)".gates.facing set value west
$execute if block ~ ~ ~ #minecraft:fence_gates[facing=west] run data modify storage ts_stick:pack_data players."$(UUID)".gates.facing set value south
$execute if block ~ ~ ~ #minecraft:fence_gates[facing=south] run data modify storage ts_stick:pack_data players."$(UUID)".gates.facing set value north

#history
$data modify storage ts_stick:pack_data players."$(UUID)".gates.recent_state set from storage ts_stick:pack_data players."$(UUID)".gates.facing

$function ts_stick:process/set_block/gates with storage ts_stick:pack_data players."$(UUID)".gates