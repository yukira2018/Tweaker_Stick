$execute if block ~ ~ ~ #ts_stick:supported_blocks[tip=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "tip=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[tip=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "tip=false"
