$execute if block ~ ~ ~ #ts_stick:supported_blocks[up=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.up set value "true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[up=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.up set value "false"
