$execute if block ~ ~ ~ #ts_stick:cave_spikes[thickness=tip] run data modify storage ts_stick:pack_data players."$(UUID)".dripstone.thickness set value tip_merge
$execute if block ~ ~ ~ #ts_stick:cave_spikes[thickness=tip_merge] run data modify storage ts_stick:pack_data players."$(UUID)".dripstone.thickness set value frustum
$execute if block ~ ~ ~ #ts_stick:cave_spikes[thickness=frustum] run data modify storage ts_stick:pack_data players."$(UUID)".dripstone.thickness set value middle
$execute if block ~ ~ ~ #ts_stick:cave_spikes[thickness=middle] run data modify storage ts_stick:pack_data players."$(UUID)".dripstone.thickness set value base
$execute if block ~ ~ ~ #ts_stick:cave_spikes[thickness=base] run data modify storage ts_stick:pack_data players."$(UUID)".dripstone.thickness set value tip

$data modify storage ts_stick:pack_data players."$(UUID)".dripstone.recent_state set from storage ts_stick:pack_data players."$(UUID)".dripstone.thickness

$function ts_stick:process/set_block/dripstone with storage ts_stick:pack_data players."$(UUID)".dripstone