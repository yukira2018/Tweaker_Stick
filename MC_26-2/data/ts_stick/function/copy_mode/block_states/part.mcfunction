$execute if block ~ ~ ~ #ts_stick:supported_blocks[part=head] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "part=head"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[part=foot] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "part=foot"

