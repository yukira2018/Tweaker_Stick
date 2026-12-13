$execute if block ~ ~ ~ #ts_stick:log[axis=x] run data modify storage ts_stick:blockstatev4 players."$(UUID)".log.axis set value x
$execute if block ~ ~ ~ #ts_stick:log[axis=y] run data modify storage ts_stick:blockstatev4 players."$(UUID)".log.axis set value y
$execute if block ~ ~ ~ #ts_stick:log[axis=z] run data modify storage ts_stick:blockstatev4 players."$(UUID)".log.axis set value z

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".log.recent_state run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".log.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".log.axis

$execute if block ~ ~ ~ #ts_stick:log[axis=x] if data storage ts_stick:blockstatev4 players."$(UUID)".log{recent_state:"x"} run return run \
    function ts_stick:process/data_cycle/log with entity @s
$execute if block ~ ~ ~ #ts_stick:log[axis=y] if data storage ts_stick:blockstatev4 players."$(UUID)".log{recent_state:"y"} run return run \
    function ts_stick:process/data_cycle/log with entity @s
$execute if block ~ ~ ~ #ts_stick:log[axis=z] if data storage ts_stick:blockstatev4 players."$(UUID)".log{recent_state:"z"} run return run \
    function ts_stick:process/data_cycle/log with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".log.axis set from storage ts_stick:blockstatev4 players."$(UUID)".log.recent_state

$function ts_stick:process/set_block/log with storage ts_stick:blockstatev4 players."$(UUID)".log