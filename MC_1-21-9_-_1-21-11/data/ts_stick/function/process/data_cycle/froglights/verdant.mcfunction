$execute if block ~ ~ ~ minecraft:verdant_froglight[axis=x] run data modify storage ts_stick:blockstatev4 players."$(UUID)".verdant.axis set value y
$execute if block ~ ~ ~ minecraft:verdant_froglight[axis=y] run data modify storage ts_stick:blockstatev4 players."$(UUID)".verdant.axis set value z
$execute if block ~ ~ ~ minecraft:verdant_froglight[axis=z] run data modify storage ts_stick:blockstatev4 players."$(UUID)".verdant.axis set value x

$data modify storage ts_stick:blockstatev4 players."$(UUID)".verdant.recent_state_axis set from storage ts_stick:blockstatev4 players."$(UUID)".verdant.axis

$function ts_stick:process/set_block/froglights/verdant with storage ts_stick:blockstatev4 players."$(UUID)".verdant