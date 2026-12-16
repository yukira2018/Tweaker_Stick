$execute if block ~ ~ ~ #ts_stick:supported_blocks[extended=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "extended=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[extended=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "extended=false"
