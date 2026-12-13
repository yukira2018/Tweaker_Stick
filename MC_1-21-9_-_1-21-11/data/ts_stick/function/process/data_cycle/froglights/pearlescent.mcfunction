$execute if block ~ ~ ~ minecraft:pearlescent_froglight[axis=x] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pearlescent.axis set value y
$execute if block ~ ~ ~ minecraft:pearlescent_froglight[axis=y] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pearlescent.axis set value z
$execute if block ~ ~ ~ minecraft:pearlescent_froglight[axis=z] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pearlescent.axis set value x

$data modify storage ts_stick:blockstatev4 players."$(UUID)".pearlescent.recent_state_axis set from storage ts_stick:blockstatev4 players."$(UUID)".pearlescent.axis

$function ts_stick:process/set_block/froglights/pearlescent with storage ts_stick:blockstatev4 players."$(UUID)".pearlescent