playsound minecraft:block.note_block.bell master @s
tellraw @s {text:"Tool Notification!",color:"#ff0000",bold:1b}
tellraw @s \
{text:"Theres some changes made to the ",type:"text",extra:[{text:"Tweaker Stick's Tool.",color:"yellow",bold:1b,italic:0b}," Pls re-craft the tool to apply the changes."],color:"red"}