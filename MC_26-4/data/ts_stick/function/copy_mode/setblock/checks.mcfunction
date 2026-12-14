#tellraw @s "DEBUG:Checks"


scoreboard players set @s execute 0

function ts_stick:process/block_id with entity @s
function ts_stick:copy_mode/tool/replace_id with entity @s

function ts_stick:copy_mode/setblock/setblock with entity @s SelectedItem.components."minecraft:custom_data"

#function ts_stick:copy_mode/setblock/setblock with entity @s SelectedItem.components."minecraft:custom_data"

#check if the suppid setblock function is executed. I have no idea how to do this cleanly.
execute if score @s execute matches 0 run \
title @s actionbar {text:"ERROR: Invalid Block to SET",color:red}