$execute if block ~ ~ ~ minecraft:pearlescent_froglight[axis=x] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pearlescent.axis set value x
$execute if block ~ ~ ~ minecraft:pearlescent_froglight[axis=y] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pearlescent.axis set value y
$execute if block ~ ~ ~ minecraft:pearlescent_froglight[axis=z] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pearlescent.axis set value z

$data modify storage ts_stick:blockstatev4 players."$(UUID)".pearlescent.id set value "minecraft:pearlescent_froglight"