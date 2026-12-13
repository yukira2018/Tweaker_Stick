$execute if block ~ ~ ~ #ts_stick:supported_blocks[delay=1] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.delay set value 1
$execute if block ~ ~ ~ #ts_stick:supported_blocks[delay=2] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.delay set value 2
$execute if block ~ ~ ~ #ts_stick:supported_blocks[delay=3] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.delay set value 3
$execute if block ~ ~ ~ #ts_stick:supported_blocks[delay=4] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.delay set value 4

