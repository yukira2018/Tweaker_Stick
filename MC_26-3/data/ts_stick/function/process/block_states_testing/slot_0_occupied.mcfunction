$execute if block ~ ~ ~ #ts_stick:supported_blocks[slot_0_occupied=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.slot_0_occupied set value "slot_0_occupied=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[slot_0_occupied=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.slot_0_occupied set value "slot_0_occupied=false"
