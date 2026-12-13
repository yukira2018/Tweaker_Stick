$execute if block ~ ~ ~ minecraft:pink_petals[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.facing set value "north"
$execute if block ~ ~ ~ minecraft:pink_petals[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.facing set value "east"
$execute if block ~ ~ ~ minecraft:pink_petals[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.facing set value "west"
$execute if block ~ ~ ~ minecraft:pink_petals[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.facing set value "south"

$execute if block ~ ~ ~ minecraft:pink_petals[flower_amount=1] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.flower_amount set value "1"
$execute if block ~ ~ ~ minecraft:pink_petals[flower_amount=2] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.flower_amount set value "2"
$execute if block ~ ~ ~ minecraft:pink_petals[flower_amount=3] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.flower_amount set value "3"
$execute if block ~ ~ ~ minecraft:pink_petals[flower_amount=4] run data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.flower_amount set value "4"

$data modify storage ts_stick:blockstatev4 players."$(UUID)".pink_petals.id set value "minecraft:pink_petals"

