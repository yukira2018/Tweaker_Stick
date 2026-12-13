$execute if block ~ ~ ~ #ts_stick:supported_blocks[half=top] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.half set value "top"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[half=bottom] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.half set value "bottom"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[half=upper] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.half set value "upper"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[half=lower] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.half set value "lower"
