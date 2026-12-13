$execute if block ~ ~ ~ #ts_stick:log[axis=x] run data modify storage ts_stick:blockstatev4 players."$(UUID)".log.axis set value y
$execute if block ~ ~ ~ #ts_stick:log[axis=y] run data modify storage ts_stick:blockstatev4 players."$(UUID)".log.axis set value z
$execute if block ~ ~ ~ #ts_stick:log[axis=z] run data modify storage ts_stick:blockstatev4 players."$(UUID)".log.axis set value x

$data modify storage ts_stick:blockstatev4 players."$(UUID)".log.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".log.axis

$function ts_stick:process/set_block/log with storage ts_stick:blockstatev4 players."$(UUID)".log