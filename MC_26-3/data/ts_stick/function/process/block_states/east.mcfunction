$execute if block ~ ~ ~ #ts_stick:supported_blocks[east=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.east set value "true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[east=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.east set value "false"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[east=none] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.east set value "none"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[east=side] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.east set value "side"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[east=up] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.east set value "up"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[east=low] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.east set value "low"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[east=tall] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.east set value "tall"