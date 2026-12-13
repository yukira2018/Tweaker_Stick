$execute if block ~ ~ ~ #ts_stick:supported_blocks[slot_1_occupied=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.slot_1_occupied set value "slot_1_occupied=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[slot_1_occupied=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.slot_1_occupied set value "slot_1_occupied=false"
