$execute if block ~ ~ ~ #ts_stick:supported_blocks[side_chain=unconnected] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.side_chain set value "unconnected"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[side_chain=right] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.side_chain set value "right"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[side_chain=center] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.side_chain set value "center"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[side_chain=left] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.side_chain set value "left"
