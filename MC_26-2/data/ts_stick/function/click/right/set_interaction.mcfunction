$execute at @n[type=marker,tag=ts_block_select,nbt={data:{owner:{UUID:$(UUID)}}}] run function ts_stick:click/right/check with entity @s

#clear temp
$data remove storage ts_stick:pack_data players."$(UUID)".temp
