$execute if block ~ ~ ~ #ts_stick:supported_blocks[occupied=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.occupied set value "true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[occupied=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.occupied set value "false"
