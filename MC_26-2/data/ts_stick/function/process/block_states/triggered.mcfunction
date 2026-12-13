$execute if block ~ ~ ~ #ts_stick:supported_blocks[triggered=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.triggered set value "true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[triggered=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.triggered set value "false"
