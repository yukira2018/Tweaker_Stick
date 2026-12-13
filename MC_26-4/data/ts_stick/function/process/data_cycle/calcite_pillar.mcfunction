$execute if block ~ ~ ~ minecraft:calcite_pillar[axis=x] run data modify storage ts_stick:pack_data players."$(UUID)".calcite_pillar.axis set value y
$execute if block ~ ~ ~ minecraft:calcite_pillar[axis=y] run data modify storage ts_stick:pack_data players."$(UUID)".calcite_pillar.axis set value z
$execute if block ~ ~ ~ minecraft:calcite_pillar[axis=z] run data modify storage ts_stick:pack_data players."$(UUID)".calcite_pillar.axis set value x

$data modify storage ts_stick:pack_data players."$(UUID)".calcite_pillar.recent_state_axis set from storage ts_stick:pack_data players."$(UUID)".calcite_pillar.axis

$function ts_stick:process/set_block/calcite_pillar with storage ts_stick:pack_data players."$(UUID)".calcite_pillar

