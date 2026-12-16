$execute if block ~ ~ ~ #ts_stick:supported_blocks[occupied=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "occupied=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[occupied=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "occupied=false"
