$execute if block ~ ~ ~ minecraft:muddy_mangrove_roots[axis=y] run data modify storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots.axis set value y
$execute if block ~ ~ ~ minecraft:muddy_mangrove_roots[axis=x] run data modify storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots.axis set value x
$execute if block ~ ~ ~ minecraft:muddy_mangrove_roots[axis=z] run data modify storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots.axis set value z

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots.recent_state_axis run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots.recent_state_axis set from storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots.axis

$execute if block ~ ~ ~ minecraft:muddy_mangrove_roots[axis=y] if data storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots{recent_state_axis:"y"} run return run \
    function ts_stick:process/data_cycle/muddy_mangrove_roots with entity @s
$execute if block ~ ~ ~ minecraft:muddy_mangrove_roots[axis=x] if data storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots{recent_state_axis:"x"} run return run \
    function ts_stick:process/data_cycle/muddy_mangrove_roots with entity @s
$execute if block ~ ~ ~ minecraft:muddy_mangrove_roots[axis=z] if data storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots{recent_state_axis:"z"} run return run \
    function ts_stick:process/data_cycle/muddy_mangrove_roots with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots.axis set from storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots.recent_state_axis

$function ts_stick:process/set_block/muddy_mangrove_roots with storage ts_stick:blockstatev4 players."$(UUID)".muddy_mangrove_roots