$execute if block ~ ~ ~ #ts_stick:chain[axis=x] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chain.axis set value y
$execute if block ~ ~ ~ #ts_stick:chain[axis=y] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chain.axis set value z
$execute if block ~ ~ ~ #ts_stick:chain[axis=z] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chain.axis set value x

#set recent state
$data modify storage ts_stick:blockstatev4 players."$(UUID)".chain.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".chain.axis

$function ts_stick:process/set_block/chain with storage ts_stick:blockstatev4 players."$(UUID)".chain