$execute if data storage ts_stick:pack_data players."$(UUID)".temp.age run data modify storage ts_stick:pack_data players."$(UUID)".temp.data append value "age=$(age)"
$execute if data storage ts_stick:pack_data players."$(UUID)".temp.leaves run data modify storage ts_stick:pack_data players."$(UUID)".temp.data append value "leaves=$(leaves)"
