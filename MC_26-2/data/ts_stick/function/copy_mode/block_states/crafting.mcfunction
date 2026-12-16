$execute if block ~ ~ ~ #ts_stick:supported_blocks[crafting=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "crafting=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[crafting=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "crafting=false"
