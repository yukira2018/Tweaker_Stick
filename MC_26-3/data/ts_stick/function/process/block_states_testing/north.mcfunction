$execute if block ~ ~ ~ #ts_stick:supported_blocks[north=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.north set value "north=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[north=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.north set value "north=false"


$execute if block ~ ~ ~ #ts_stick:supported_blocks[north=none] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.north set value "north=none"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[north=side] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.north set value "north=side"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[north=up] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.north set value "north=up"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[north=low] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.north set value "north=low"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[north=tall] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.north set value "north=tall"