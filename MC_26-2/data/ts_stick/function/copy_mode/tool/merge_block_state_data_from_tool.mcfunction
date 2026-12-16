$item modify entity @s weapon.mainhand \
{function:"minecraft:set_custom_data",tag:{merge_block_state:"$(rblock_state),"}}

function ts_stick:process/clear_per_player_temp with entity @s