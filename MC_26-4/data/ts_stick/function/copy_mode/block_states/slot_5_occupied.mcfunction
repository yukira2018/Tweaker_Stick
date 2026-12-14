$execute if block ~ ~ ~ #ts_stick:supported_blocks[slot_5_occupied=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "slot_5_occupied=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[slot_5_occupied=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "slot_5_occupied=false"
