$execute if block ~ ~ ~ minecraft:muddy_mangrove_roots[axis=x] run data modify storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots.axis set value y
$execute if block ~ ~ ~ minecraft:muddy_mangrove_roots[axis=y] run data modify storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots.axis set value z
$execute if block ~ ~ ~ minecraft:muddy_mangrove_roots[axis=z] run data modify storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots.axis set value x

$data modify storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots.recent_state_axis set from storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots.axis

$function ts_stick:process/set_block/muddy_mangrove_roots with storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots

