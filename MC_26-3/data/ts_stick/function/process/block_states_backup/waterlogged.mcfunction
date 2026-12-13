$execute if block ~ ~ ~ #ts_stick:supported_blocks[waterlogged=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.waterlogged set value "true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[waterlogged=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.waterlogged set value "false"
