$data modify storage ts_stick:pack_data players."$(UUID)".temp.obj1 set from storage ts_stick:pack_data players."$(UUID)".temp.blockdata[0]
$data remove storage ts_stick:pack_data players."$(UUID)".temp.blockdata[0]

$execute unless data storage ts_stick:pack_data players."$(UUID)".temp.block_state run return run function ts_stick:copy_mode/select/set_block_state with entity @s

$function ts_stick:copy_mode/select/merge with storage ts_stick:pack_data players."$(UUID)".temp