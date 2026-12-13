$execute if entity @s[scores={ts_dripleaf=1}] if block ~ ~ ~ minecraft:big_dripleaf[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.facing set value south
$execute if entity @s[scores={ts_dripleaf=1}] if block ~ ~ ~ minecraft:big_dripleaf[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.facing set value west
$execute if entity @s[scores={ts_dripleaf=1}] if block ~ ~ ~ minecraft:big_dripleaf[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.facing set value east
$execute if entity @s[scores={ts_dripleaf=1}] if block ~ ~ ~ minecraft:big_dripleaf[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.facing set value north

$execute if entity @s[scores={ts_dripleaf=2}] if block ~ ~ ~ minecraft:big_dripleaf[tilt=none] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.tilt set value unstable
$execute if entity @s[scores={ts_dripleaf=2}] if block ~ ~ ~ minecraft:big_dripleaf[tilt=unstable] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.tilt set value partial
$execute if entity @s[scores={ts_dripleaf=2}] if block ~ ~ ~ minecraft:big_dripleaf[tilt=partial] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.tilt set value full
$execute if entity @s[scores={ts_dripleaf=2}] if block ~ ~ ~ minecraft:big_dripleaf[tilt=full] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.tilt set value none

$execute if entity @s[scores={ts_dripleaf=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.facing
$execute if entity @s[scores={ts_dripleaf=2}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.recent_state_tilt set from storage ts_stick:blockstatev4 players."$(UUID)".dripleaf.tilt

$function ts_stick:process/set_block/dripleaf with storage ts_stick:blockstatev4 players."$(UUID)".dripleaf