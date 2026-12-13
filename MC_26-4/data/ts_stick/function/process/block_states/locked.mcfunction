$execute if block ~ ~ ~ #ts_stick:supported_blocks[locked=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.locked set value "true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[locked=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.locked set value "false"
