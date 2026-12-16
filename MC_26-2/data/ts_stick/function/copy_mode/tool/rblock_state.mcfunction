$item modify entity @s weapon.mainhand \
{function:"minecraft:copy_custom_data",source:{type:"minecraft:storage",source:"ts_stick:pack_data"},ops:[{source:"players.\"$(UUID)\".temp.block_state",target:"rblock_state",op:"replace"}]}

function ts_stick:process/clear_per_player_temp with entity @s