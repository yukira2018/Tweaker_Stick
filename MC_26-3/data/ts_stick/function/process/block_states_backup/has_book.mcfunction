$execute if block ~ ~ ~ #ts_stick:supported_blocks[has_book=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.has_book set value "true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[has_book=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.has_book set value "false"
