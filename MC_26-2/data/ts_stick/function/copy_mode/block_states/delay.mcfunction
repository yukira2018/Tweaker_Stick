$execute if block ~ ~ ~ #ts_stick:supported_blocks[delay=1] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "delay=1"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[delay=2] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "delay=2"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[delay=3] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "delay=3"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[delay=4] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "delay=4"

