$execute if block ~ ~ ~ #ts_stick:supported_blocks[south=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "south=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[south=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "south=false"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[south=none] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "south=none"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[south=side] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "south=side"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[south=up] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "south=up"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[south=low] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "south=low"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[south=tall] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "south=tall"