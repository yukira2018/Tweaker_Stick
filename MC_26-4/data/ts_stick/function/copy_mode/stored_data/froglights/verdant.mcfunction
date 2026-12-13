$execute if block ~ ~ ~ minecraft:verdant_froglight[axis=x] run data modify storage ts_stick:blockstatev4 players."$(UUID)".verdant.axis set value x
$execute if block ~ ~ ~ minecraft:verdant_froglight[axis=y] run data modify storage ts_stick:blockstatev4 players."$(UUID)".verdant.axis set value y
$execute if block ~ ~ ~ minecraft:verdant_froglight[axis=z] run data modify storage ts_stick:blockstatev4 players."$(UUID)".verdant.axis set value z

$data modify storage ts_stick:blockstatev4 players."$(UUID)".verdant.id set value "minecraft:verdant_froglight"