$data modify storage ts_stick:pack_data players."$(UUID)".temp.block_state set from storage ts_stick:pack_data players."$(UUID)".temp.obj1

$execute if data storage ts_stick:pack_data players."$(UUID)".temp.blockdata[0] run return run function ts_stick:copy_mode/select/set_object with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".selected_block.block_states set from storage ts_stick:pack_data players."$(UUID)".temp.block_state

$data remove storage ts_stick:pack_data players."$(UUID)".temp