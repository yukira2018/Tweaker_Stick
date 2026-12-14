$execute if block ~ ~ ~ #ts_stick:supported_blocks[attached=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "attached=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[attached=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "attached=false"
