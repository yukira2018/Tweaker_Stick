$execute if block ~ ~ ~ #ts_stick:supported_blocks[tilt=none] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "tilt=none"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[tilt=unstable] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "tilt=unstable"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[tilt=partial] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "tilt=partial"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[tilt=full] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "tilt=full"
