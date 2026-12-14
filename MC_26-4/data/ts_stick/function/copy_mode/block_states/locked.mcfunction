$execute if block ~ ~ ~ #ts_stick:supported_blocks[locked=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "locked=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[locked=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "locked=false"
