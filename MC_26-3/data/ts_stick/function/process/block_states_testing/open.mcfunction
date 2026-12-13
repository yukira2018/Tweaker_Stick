$execute if block ~ ~ ~ #ts_stick:supported_blocks[open=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.open set value "open=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[open=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.open set value "open=false"
