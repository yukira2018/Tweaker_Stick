$execute if block ~ ~ ~ #ts_stick:supported_blocks[down=true] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "down=true"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[down=false] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "down=false"
