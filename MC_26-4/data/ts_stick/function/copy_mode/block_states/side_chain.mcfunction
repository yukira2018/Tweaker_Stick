$execute if block ~ ~ ~ #ts_stick:supported_blocks[side_chain=unconnected] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "unconnected"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[side_chain=right] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "right"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[side_chain=center] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "center"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[side_chain=left] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "left"
