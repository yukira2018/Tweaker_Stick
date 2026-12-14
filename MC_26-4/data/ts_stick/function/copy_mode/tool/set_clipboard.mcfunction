$item modify entity @s weapon.mainhand \
{type:"minecraft:set_components",components:{"minecraft:custom_data":{tool:"ts_stick",version:"3.1",is_copy_mode:1b,copied_id:"$(id)",block_state:"$(block_state)"},"minecraft:lore":[{text:"Copy Mode",color:"light_purple",bold:1b,italic:0b},{text:"Left click to copy blockstate",color:"white"},{text:"Right click to set blockstate",color:"white"},"Copied Block: $(id)","Tool Version: 3.1"]}}

$data remove storage ts_stick:pack_data players."$(UUID)".temp