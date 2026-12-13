$execute if block ~ ~ ~ #ts_stick:supported_blocks[south=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.south set value "true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[south=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.south set value "false"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[south=none] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.south set value "none"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[south=side] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.south set value "side"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[south=up] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.south set value "up"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[south=low] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.south set value "low"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[south=tall] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.south set value "tall"