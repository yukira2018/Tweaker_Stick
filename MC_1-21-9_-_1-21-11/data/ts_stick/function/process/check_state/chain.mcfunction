#get_data
$execute if block ~ ~ ~ #ts_stick:chain[axis=x] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chain.axis set value y
$execute if block ~ ~ ~ #ts_stick:chain[axis=y] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chain.axis set value y
$execute if block ~ ~ ~ #ts_stick:chain[axis=z] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chain.axis set value y
$execute if block ~ ~ ~ #ts_stick:chain[waterlogged=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chain.waterlogged set value "false"
$execute if block ~ ~ ~ #ts_stick:chain[waterlogged=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chain.waterlogged set value "true"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".chain.recent_state run data modify storage ts_stick:blockstatev4 players."$(UUID)".chain.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".chain.axis

$execute if block ~ ~ ~ #ts_stick:chain[axis=x] if data storage ts_stick:blockstatev4 players."$(UUID)".chain{recent_state:"x"} run return run \
    function ts_stick:process/data_cycle/chain with entity @s

$execute if block ~ ~ ~ #ts_stick:chain[axis=y] if data storage ts_stick:blockstatev4 players."$(UUID)".chain{recent_state:"y"} run return run \
    function ts_stick:process/data_cycle/chain with entity @s

$execute if block ~ ~ ~ #ts_stick:chain[axis=z] if data storage ts_stick:blockstatev4 players."$(UUID)".chain{recent_state:"z"} run return run \
    function ts_stick:process/data_cycle/chain with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".chain.axis set from storage ts_stick:blockstatev4 players."$(UUID)".chain.recent_state

$function ts_stick:process/set_block/chain with storage ts_stick:blockstatev4 players."$(UUID)".chain