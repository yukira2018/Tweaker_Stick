$execute at @n[type=marker,tag=ts_block_select,nbt={data:{owner:{UUID:$(UUID)}}}] if block ~ ~ ~ #ts_stick:supported_blocks run function ts_stick:copy_mode/select/select with entity @s
