$item modify entity @s weapon.mainhand \
{type:"minecraft:set_components",components:{"minecraft:custom_data":{tool:"ts_stick",version:"3.1",is_copy_mode:1b},"minecraft:lore":[{text:"Copy Mode",color:"light_purple",bold:1b,italic:0b},{text:"Left click to copy blockstate",color:"white"},{text:"Right click to set blockstate",color:"white"},"Tool Version: 3.1",{"text":"Selected: ",color:"white",extra:[{"text":"$(selected_block)",color:"green"}]}]}}

tellraw @a "set_lore"