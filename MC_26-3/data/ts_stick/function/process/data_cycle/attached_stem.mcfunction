$execute if block ~ ~ ~ #ts_stick:ts_attached_stem[facing=north] run data modify storage ts_stick:pack_data players."$(UUID)".pumpkin.facing set value south
$execute if block ~ ~ ~ #ts_stick:ts_attached_stem[facing=south] run data modify storage ts_stick:pack_data players."$(UUID)".pumpkin.facing set value west
$execute if block ~ ~ ~ #ts_stick:ts_attached_stem[facing=west] run data modify storage ts_stick:pack_data players."$(UUID)".pumpkin.facing set value east
$execute if block ~ ~ ~ #ts_stick:ts_attached_stem[facing=east] run data modify storage ts_stick:pack_data players."$(UUID)".pumpkin.facing set value north

$data modify storage ts_stick:pack_data players."$(UUID)".pumpkin.recent_state set from storage ts_stick:pack_data players."$(UUID)".pumpkin.facing

$function ts_stick:process/set_block/attached_stem with storage ts_stick:pack_data players."$(UUID)".pumpkin