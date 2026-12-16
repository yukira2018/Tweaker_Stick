$execute if block ~ ~ ~ #ts_stick:supported_blocks[side_chain=unconnected] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "side_chain=unconnected"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[side_chain=right] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "side_chain=right"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[side_chain=center] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "side_chain=center"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[side_chain=left] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "side_chain=left"
