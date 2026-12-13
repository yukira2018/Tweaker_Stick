$execute if block ~ ~ ~ #ts_stick:supported_blocks[segment_amount=1] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.segment_amount set value "segment_amount=1"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[segment_amount=2] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.segment_amount set value "segment_amount=2"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[segment_amount=3] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.segment_amount set value "segment_amount=3"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[segment_amount=4] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.segment_amount set value "segment_amount=4"
