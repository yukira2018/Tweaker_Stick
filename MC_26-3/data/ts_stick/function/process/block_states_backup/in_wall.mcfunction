$execute if block ~ ~ ~ #ts_stick:supported_blocks[in_wall=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.in_wall set value "true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[in_wall=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.in_wall set value "false"
