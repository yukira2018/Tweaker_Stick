item modify entity @s weapon.mainhand \
{type:"minecraft:set_components",components:{"minecraft:custom_data":{tool:"ts_stick",version:"3.1",is_copy_mode:0b},"minecraft:lore":[{text:"Left Click to Select BlockState",color:"white"},{text:"Right Click to SET BlockState",color:"white"},{text:"Tool_version: v3.1",color:"light_purple",bold:1b,italic:0b}]}}

playsound minecraft:block.note_block.bell player @s
tellraw @s "Tool is automatically upgraded"