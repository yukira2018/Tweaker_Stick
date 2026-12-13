$execute if block ~ ~ ~ #ts_stick:beds[facing=north] run data modify storage ts_stick:pack_data players."$(UUID)".bed.facing set value "east"
$execute if block ~ ~ ~ #ts_stick:beds[facing=east] run data modify storage ts_stick:pack_data players."$(UUID)".bed.facing set value "west"
$execute if block ~ ~ ~ #ts_stick:beds[facing=west] run data modify storage ts_stick:pack_data players."$(UUID)".bed.facing set value "south"
$execute if block ~ ~ ~ #ts_stick:beds[facing=south] run data modify storage ts_stick:pack_data players."$(UUID)".bed.facing set value "north"

$data modify storage ts_stick:pack_data players."$(UUID)".bed.recent_state set from storage ts_stick:pack_data players."$(UUID)".bed.facing

$function ts_stick:process/set_block/bed with storage ts_stick:pack_data players."$(UUID)".bed

