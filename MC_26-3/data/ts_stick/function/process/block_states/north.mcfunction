$execute if block ~ ~ ~ #ts_stick:supported_blocks[north=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.north set value "true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[north=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.north set value "false"


$execute if block ~ ~ ~ #ts_stick:supported_blocks[north=none] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.north set value "none"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[north=side] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.north set value "side"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[north=up] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.north set value "up"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[north=low] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.north set value "low"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[north=tall] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.north set value "tall"