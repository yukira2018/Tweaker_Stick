$execute if block ~ ~ ~ #ts_stick:supported_blocks[type=top] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.type set value "top"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[type=bottom] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.type set value "bottom"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[type=double] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.type set value "double"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[type=single] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.type set value "single"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[type=left] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.type set value "left"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[type=right] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.type set value "right"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[type=normal] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.type set value "normal"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[type=sticky] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.type set value "sticky"
