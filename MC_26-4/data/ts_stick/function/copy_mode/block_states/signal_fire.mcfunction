$execute if block ~ ~ ~ #ts_stick:supported_blocks[signal_fire=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "signal_fire=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[signal_fire=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "signal_fire=false"
