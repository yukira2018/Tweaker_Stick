execute as @e[type=interaction,tag=ts_block_select] at @s run function ts_stick:check_player_online with entity @s data.owner

schedule function ts_stick:set_check_exe 20t