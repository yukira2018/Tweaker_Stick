$execute if block ~ ~ ~ #ts_stick:supported_blocks[leaves=none] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.leaves set value "leaves=none"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[leaves=small] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.leaves set value "leaves=small"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[leaves=large] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.leaves set value "leaves=large"


