$execute if block ~ ~ ~ #ts_stick:supported_blocks[hinge=left] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "hinge=left"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[hinge=right] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "hinge=right"
