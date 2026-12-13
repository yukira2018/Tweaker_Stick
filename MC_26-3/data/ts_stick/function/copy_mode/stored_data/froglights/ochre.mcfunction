$execute if block ~ ~ ~ minecraft:ochre_froglight[axis=x] run data modify storage ts_stick:blockstatev4 players."$(UUID)".ochre.axis set value x
$execute if block ~ ~ ~ minecraft:ochre_froglight[axis=y] run data modify storage ts_stick:blockstatev4 players."$(UUID)".ochre.axis set value y
$execute if block ~ ~ ~ minecraft:ochre_froglight[axis=z] run data modify storage ts_stick:blockstatev4 players."$(UUID)".ochre.axis set value z

$data modify storage ts_stick:blockstatev4 players."$(UUID)".ochre.id set value "minecraft:ochre_froglight"