$execute if block ~ ~ ~ #ts_stick:supported_blocks[slot_3_occupied=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.slot_3_occupied set value "true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[slot_3_occupied=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.slot_3_occupied set value "false"
