$execute if block ~ ~ ~ minecraft:icicle[thickness=tip] run data modify storage ts_stick:pack_data players."$(UUID)".icicle.thickness set value tip_merge
$execute if block ~ ~ ~ minecraft:icicle[thickness=tip_merge] run data modify storage ts_stick:pack_data players."$(UUID)".icicle.thickness set value frustum
$execute if block ~ ~ ~ minecraft:icicle[thickness=frustum] run data modify storage ts_stick:pack_data players."$(UUID)".icicle.thickness set value middle
$execute if block ~ ~ ~ minecraft:icicle[thickness=middle] run data modify storage ts_stick:pack_data players."$(UUID)".icicle.thickness set value base
$execute if block ~ ~ ~ minecraft:icicle[thickness=base] run data modify storage ts_stick:pack_data players."$(UUID)".icicle.thickness set value tip

$data modify storage ts_stick:pack_data players."$(UUID)".icicle.recent_state set from storage ts_stick:pack_data players."$(UUID)".icicle.thickness

$function ts_stick:process/set_block/icicle with storage ts_stick:pack_data players."$(UUID)".icicle