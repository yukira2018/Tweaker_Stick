$execute if block ~ ~ ~ #ts_stick:supported_blocks[flower_amount=0] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.flower_amount set value 0
$execute if block ~ ~ ~ #ts_stick:supported_blocks[flower_amount=1] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.flower_amount set value 1
$execute if block ~ ~ ~ #ts_stick:supported_blocks[flower_amount=2] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.flower_amount set value 2
$execute if block ~ ~ ~ #ts_stick:supported_blocks[flower_amount=3] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.flower_amount set value 3
$execute if block ~ ~ ~ #ts_stick:supported_blocks[flower_amount=4] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.flower_amount set value 4
