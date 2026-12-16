$execute if block ~ ~ ~ #ts_stick:supported_blocks[hanging=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "hanging=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[hanging=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "hanging=false"
