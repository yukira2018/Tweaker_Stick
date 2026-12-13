$execute if block ~ ~ ~ minecraft:ochre_froglight[axis=x] run data modify storage ts_stick:blockstatev4 players."$(UUID)".ochre.axis set value y
$execute if block ~ ~ ~ minecraft:ochre_froglight[axis=y] run data modify storage ts_stick:blockstatev4 players."$(UUID)".ochre.axis set value z
$execute if block ~ ~ ~ minecraft:ochre_froglight[axis=z] run data modify storage ts_stick:blockstatev4 players."$(UUID)".ochre.axis set value x

$data modify storage ts_stick:blockstatev4 players."$(UUID)".ochre.recent_state_axis set from storage ts_stick:blockstatev4 players."$(UUID)".ochre.axis

$function ts_stick:process/set_block/froglights/ochre with storage ts_stick:blockstatev4 players."$(UUID)".ochre