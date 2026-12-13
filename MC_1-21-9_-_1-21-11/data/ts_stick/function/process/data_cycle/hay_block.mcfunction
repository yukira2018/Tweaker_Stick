$execute if block ~ ~ ~ minecraft:hay_block[axis=x] run data modify storage ts_stick:blockstatev4 players."$(UUID)".hay_block.axis set value y
$execute if block ~ ~ ~ minecraft:hay_block[axis=y] run data modify storage ts_stick:blockstatev4 players."$(UUID)".hay_block.axis set value z
$execute if block ~ ~ ~ minecraft:hay_block[axis=z] run data modify storage ts_stick:blockstatev4 players."$(UUID)".hay_block.axis set value x

$data modify storage ts_stick:blockstatev4 players."$(UUID)".hay_block.recent_state_axis set from storage ts_stick:blockstatev4 players."$(UUID)".hay_block.axis

$function ts_stick:process/set_block/hay_block with storage ts_stick:blockstatev4 players."$(UUID)".hay_block