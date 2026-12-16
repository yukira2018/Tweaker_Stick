$execute if block ~ ~ ~ #ts_stick:supported_blocks[powered=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "powered=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[powered=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "powered=false"
