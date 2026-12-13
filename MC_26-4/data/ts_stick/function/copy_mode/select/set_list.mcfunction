execute if data storage ts_stick:pack_data players."$(UUID)".temp.age run \
    data modify storage ts_stick:pack_data players."$(UUID)".temp.block_state append value "age=$(age)"

execute if data storage ts_stick:pack_data players."$(UUID)".temp.leaves run \
    data modify storage ts_stick:pack_data players."$(UUID)".temp.block_state append value "leaves=$(leaves)"


function ts_stick:copy_mode/select/set_object with entity @s