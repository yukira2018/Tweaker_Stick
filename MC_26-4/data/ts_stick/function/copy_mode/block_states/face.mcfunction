$execute if block ~ ~ ~ #ts_stick:supported_blocks[face=floor] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "face=floor"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[face=wall] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "face=wall"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[face=ceiling] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "face=ceiling"
