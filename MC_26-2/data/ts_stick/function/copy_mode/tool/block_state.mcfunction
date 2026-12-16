$item modify entity @s weapon.mainhand \
{function:"minecraft:set_components",components:{"minecraft:custom_data":{tool:"ts_stick",version:"3.1",is_copy_mode:1b,copied_id:"$(id)",block_state:"$(block_state)",rblock_state:""},"minecraft:lore":[{text:"Copy Mode",color:"light_purple",bold:1b,italic:0b},{text:"Left click to copy blockstate",color:"white"},{text:"Right click to set blockstate",color:"white"},"Copied Block: $(id)","Tool Version: 3.1"]}}

#$item modify entity @s weapon.mainhand \
{type:"minecraft:copy_custom_data",source:{type:"minecraft:storage",source:"ts_stick:pack_data"},ops:[{source:"players.\"$(UUID)\".temp.id",target:"copied_id",op:"replace"},{source:"players.\"$(UUID)\".temp.block_state",target:"block_state",op:"replace"}]}


function ts_stick:process/clear_per_player_temp with entity @s