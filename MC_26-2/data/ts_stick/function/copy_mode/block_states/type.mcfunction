$execute if block ~ ~ ~ #ts_stick:supported_blocks[type=top] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "type=top"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[type=bottom] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "type=bottom"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[type=double] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "type=double"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[type=single] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "type=single"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[type=left] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "type=left"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[type=right] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "type=right"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[type=normal] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "type=normal"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[type=sticky] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "type=sticky"
