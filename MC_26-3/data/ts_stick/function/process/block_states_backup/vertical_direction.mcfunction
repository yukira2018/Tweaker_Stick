$execute if block ~ ~ ~ #ts_stick:supported_blocks[vertical_direction=up] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.vertical_direction set value "up"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[vertical_direction=down] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.vertical_direction set value "down"
