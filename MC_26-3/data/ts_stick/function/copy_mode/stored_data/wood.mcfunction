$execute if block ~ ~ ~ #ts_stick:wood[axis=x] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wood.axis set value x
$execute if block ~ ~ ~ #ts_stick:wood[axis=y] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wood.axis set value y
$execute if block ~ ~ ~ #ts_stick:wood[axis=z] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wood.axis set value z

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".wood.recent_state run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".wood.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".wood.axis

$execute if block ~ ~ ~ #ts_stick:wood[axis=x] if data storage ts_stick:blockstatev4 players."$(UUID)".wood{recent_state:"x"} run return run \
    function ts_stick:process/data_cycle/wood with entity @s
$execute if block ~ ~ ~ #ts_stick:wood[axis=y] if data storage ts_stick:blockstatev4 players."$(UUID)".wood{recent_state:"y"} run return run \
    function ts_stick:process/data_cycle/wood with entity @s
$execute if block ~ ~ ~ #ts_stick:wood[axis=z] if data storage ts_stick:blockstatev4 players."$(UUID)".wood{recent_state:"z"} run return run \
    function ts_stick:process/data_cycle/wood with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".wood.axis set from storage ts_stick:blockstatev4 players."$(UUID)".wood.recent_state

$function ts_stick:process/set_block/wood with storage ts_stick:blockstatev4 players."$(UUID)".wood