$execute if block ~ ~ ~ #ts_stick:supported_blocks[bloom=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.bloom set value "bloom=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[bloom=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.bloom set value "bloom=false"
