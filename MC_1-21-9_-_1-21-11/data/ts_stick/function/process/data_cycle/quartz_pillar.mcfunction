$execute if block ~ ~ ~ minecraft:quartz_pillar[axis=x] run data modify storage ts_stick:blockstatev4 players."$(UUID)".quartz_pillar.axis set value y
$execute if block ~ ~ ~ minecraft:quartz_pillar[axis=y] run data modify storage ts_stick:blockstatev4 players."$(UUID)".quartz_pillar.axis set value z
$execute if block ~ ~ ~ minecraft:quartz_pillar[axis=z] run data modify storage ts_stick:blockstatev4 players."$(UUID)".quartz_pillar.axis set value x

$data modify storage ts_stick:blockstatev4 players."$(UUID)".quartz_pillar.recent_state_axis set from storage ts_stick:blockstatev4 players."$(UUID)".quartz_pillar.axis

$function ts_stick:process/set_block/quartz_pillar with storage ts_stick:blockstatev4 players."$(UUID)".quartz_pillar

