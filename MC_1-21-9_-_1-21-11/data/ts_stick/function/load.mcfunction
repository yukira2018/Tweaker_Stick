scoreboard objectives add setup dummy
function ts_stick:setup

tellraw @a {text:"Tweaker Stick V3.9 Datapack Loaded",extra:[{text:" | ",color:"white"},{text:"MC 1.21.9 - 1.21.11",italic:1b}],color:"yellow"}




#this will execute 1 per sec, it will delete the player selection view if the player logout while still holding the tool
schedule function ts_stick:set_check_exe 20t