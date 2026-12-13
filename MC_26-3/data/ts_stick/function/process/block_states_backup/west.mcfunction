$execute if block ~ ~ ~ #ts_stick:supported_blocks[west=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.west set value "true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[west=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.west set value "false"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[west=none] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.west set value "none"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[west=side] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.west set value "side"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[west=up] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.west set value "up"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[west=low] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.west set value "low"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[west=tall] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.west set value "tall"