$execute if block ~ ~ ~ #ts_stick:supported_blocks[enable=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "enable=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[enable=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "enable=false"
