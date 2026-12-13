$execute if block ~ ~ ~ minecraft:deepslate[axis=x] run data modify storage ts_stick:blockstatev4 players."$(UUID)".deepslate.axis set value y
$execute if block ~ ~ ~ minecraft:deepslate[axis=y] run data modify storage ts_stick:blockstatev4 players."$(UUID)".deepslate.axis set value z
$execute if block ~ ~ ~ minecraft:deepslate[axis=z] run data modify storage ts_stick:blockstatev4 players."$(UUID)".deepslate.axis set value x

$data modify storage ts_stick:blockstatev4 players."$(UUID)".deepslate.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".deepslate.axis
$function ts_stick:process/set_block/deepslate with storage ts_stick:blockstatev4 players."$(UUID)".deepslate