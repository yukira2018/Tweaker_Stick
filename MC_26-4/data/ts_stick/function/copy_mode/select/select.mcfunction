#clear temp data
$data remove storage ts_stick:pack_data players."$(UUID)".temp

#get block id
function ts_stick:process/block_id with entity @s

#bruteforce get block states
function ts_stick:copy_mode/block_states/age with entity @s
function ts_stick:copy_mode/block_states/attached with entity @s
function ts_stick:copy_mode/block_states/attachment with entity @s
function ts_stick:copy_mode/block_states/axis with entity @s
function ts_stick:copy_mode/block_states/bloom with entity @s
function ts_stick:copy_mode/block_states/bottom with entity @s
function ts_stick:copy_mode/block_states/candles with entity @s
function ts_stick:copy_mode/block_states/cracked with entity @s
function ts_stick:copy_mode/block_states/crafting with entity @s
function ts_stick:copy_mode/block_states/delay with entity @s
function ts_stick:copy_mode/block_states/distance with entity @s
function ts_stick:copy_mode/block_states/down with entity @s
function ts_stick:copy_mode/block_states/east with entity @s
function ts_stick:copy_mode/block_states/enable with entity @s
function ts_stick:copy_mode/block_states/extended with entity @s
function ts_stick:copy_mode/block_states/face with entity @s
function ts_stick:copy_mode/block_states/facing with entity @s
function ts_stick:copy_mode/block_states/flower_amount with entity @s
function ts_stick:copy_mode/block_states/half with entity @s
function ts_stick:copy_mode/block_states/hanging with entity @s
function ts_stick:copy_mode/block_states/has_book with entity @s
function ts_stick:copy_mode/block_states/hinge with entity @s
function ts_stick:copy_mode/block_states/honey_level with entity @s
function ts_stick:copy_mode/block_states/in_wall with entity @s
function ts_stick:copy_mode/block_states/leaves with entity @s
function ts_stick:copy_mode/block_states/lit with entity @s
function ts_stick:copy_mode/block_states/locked with entity @s
function ts_stick:copy_mode/block_states/mode with entity @s
function ts_stick:copy_mode/block_states/north with entity @s
function ts_stick:copy_mode/block_states/occupied with entity @s
function ts_stick:copy_mode/block_states/open with entity @s
function ts_stick:copy_mode/block_states/orientation with entity @s
function ts_stick:copy_mode/block_states/part with entity @s
function ts_stick:copy_mode/block_states/potent_sulfur_state with entity @s
function ts_stick:copy_mode/block_states/power with entity @s
function ts_stick:copy_mode/block_states/powered with entity @s
function ts_stick:copy_mode/block_states/rotation with entity @s
function ts_stick:copy_mode/block_states/segment_amount with entity @s
function ts_stick:copy_mode/block_states/shape with entity @s
function ts_stick:copy_mode/block_states/side_chain with entity @s
function ts_stick:copy_mode/block_states/signal_fire with entity @s
function ts_stick:copy_mode/block_states/slot_0_occupied with entity @s
function ts_stick:copy_mode/block_states/slot_1_occupied with entity @s
function ts_stick:copy_mode/block_states/slot_2_occupied with entity @s
function ts_stick:copy_mode/block_states/slot_3_occupied with entity @s
function ts_stick:copy_mode/block_states/slot_4_occupied with entity @s
function ts_stick:copy_mode/block_states/slot_5_occupied with entity @s
function ts_stick:copy_mode/block_states/south with entity @s
function ts_stick:copy_mode/block_states/thickness with entity @s
function ts_stick:copy_mode/block_states/tilt with entity @s
function ts_stick:copy_mode/block_states/tip with entity @s
function ts_stick:copy_mode/block_states/triggered with entity @s
function ts_stick:copy_mode/block_states/type with entity @s
function ts_stick:copy_mode/block_states/up with entity @s
function ts_stick:copy_mode/block_states/vertical_direction with entity @s
function ts_stick:copy_mode/block_states/waterlogged with entity @s
function ts_stick:copy_mode/block_states/west with entity @s

$data modify storage ts_stick:pack_data players."$(UUID)".temp.UUID set value "$(UUID)"


#$data modify storage ts_stick:pack_data players."$(UUID)".clipboard set from storage ts_stick:pack_data players."$(UUID)".temp

#$function ts_stick:copy_mode/select/set_list with storage ts_stick:pack_data players."$(UUID)".temp
function ts_stick:copy_mode/select/set_object with entity @s



#$function ts_stick:copy_mode/select/set_item_lore with entity @n[type=marker,tag=ts_block_select,nbt={data:{owner:{UUID:$(UUID)}}}] data
