data modify storage ts_stick:testdata players.temp.block_state.bamboo set value "age=0"
data modify storage ts_stick:testdata players.temp.block_state.bamboo merge value "leaves=large"

execute at @n[type=marker] run function ts_stick:test2 with storage ts_stick:testdata players.temp.block_state