$execute if entity @n[type=marker,tag=ts_block_select,distance=..0.2,nbt={data:{owner:{UUID:$(UUID)}}}] run return run kill @s
execute at @s run function ts_stick:raycast_v3/block_selected/resummon_entities
kill @s