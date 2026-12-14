$execute if block ~ ~ ~ #ts_stick:supported_blocks[mode=compare] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "mode=compare"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[mode=subtract] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "mode=subtract"

