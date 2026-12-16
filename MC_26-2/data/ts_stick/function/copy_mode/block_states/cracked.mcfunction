$execute if block ~ ~ ~ #ts_stick:supported_blocks[cracked=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "cracked=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[cracked=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "cracked=false"
