$execute if block ~ ~ ~ minecraft:pointed_dripstone[thickness=tip] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.thickness set value tip_merge
$execute if block ~ ~ ~ minecraft:pointed_dripstone[thickness=tip_merge] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.thickness set value frustum
$execute if block ~ ~ ~ minecraft:pointed_dripstone[thickness=frustum] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.thickness set value middle
$execute if block ~ ~ ~ minecraft:pointed_dripstone[thickness=middle] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.thickness set value base
$execute if block ~ ~ ~ minecraft:pointed_dripstone[thickness=base] run data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.thickness set value tip

$data modify storage ts_stick:blockstatev4 players."$(UUID)".dripstone.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".dripstone.thickness

$function ts_stick:process/set_block/dripstone with storage ts_stick:blockstatev4 players."$(UUID)".dripstone