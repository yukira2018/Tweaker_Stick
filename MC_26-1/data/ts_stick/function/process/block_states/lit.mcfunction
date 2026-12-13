$execute if block ~ ~ ~ #ts_stick:supported_blocks[lit=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.lit set value "true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[lit=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.lit set value "false"
