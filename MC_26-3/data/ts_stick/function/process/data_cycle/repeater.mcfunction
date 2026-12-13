$execute if block ~ ~ ~ minecraft:repeater[facing=north] run data modify storage ts_stick:pack_data players."$(UUID)".repeater.facing set value "east"
$execute if block ~ ~ ~ minecraft:repeater[facing=east] run data modify storage ts_stick:pack_data players."$(UUID)".repeater.facing set value "west"
$execute if block ~ ~ ~ minecraft:repeater[facing=west] run data modify storage ts_stick:pack_data players."$(UUID)".repeater.facing set value "south"
$execute if block ~ ~ ~ minecraft:repeater[facing=south] run data modify storage ts_stick:pack_data players."$(UUID)".repeater.facing set value "north"

$data modify storage ts_stick:pack_data players."$(UUID)".repeater.recent_state_facing set from storage ts_stick:pack_data players."$(UUID)".repeater.facing

$function ts_stick:process/set_block/repeater with storage ts_stick:pack_data players."$(UUID)".repeater



