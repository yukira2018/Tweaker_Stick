$execute if block ~ ~ ~ #ts_stick:supported_blocks[east=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "east=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[east=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "east=false"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[east=none] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "east=none"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[east=side] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "east=side"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[east=up] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "east=up"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[east=low] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "east=low"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[east=tall] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "east=tall"