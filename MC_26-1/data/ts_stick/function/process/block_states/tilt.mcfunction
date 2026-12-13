$execute if block ~ ~ ~ #ts_stick:supported_blocks[tilt=none] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.tilt set value "none"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[tilt=unstable] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.tilt set value "unstable"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[tilt=partial] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.tilt set value "partial"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[tilt=full] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.tilt set value "full"
