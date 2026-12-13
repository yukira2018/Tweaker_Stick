$execute if block ~ ~ ~ #ts_stick:supported_blocks[axis=x] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.axis set value "x"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[axis=y] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.axis set value "y"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[axis=z] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.axis set value "z"
