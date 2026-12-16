#tellraw @s "DEBUG:Checks"


scoreboard players set @s execute 0

function ts_stick:process/block_id with entity @s
function ts_stick:copy_mode/tool/replace_id with entity @s

function ts_stick:copy_mode/select/get_restricted_block_state with entity @s
$execute if data storage ts_stick:pack_data players."$(UUID)".temp.blockdata[0] run function ts_stick:copy_mode/select/set_object with entity @s
function ts_stick:copy_mode/tool/rblock_state with entity @s


execute unless data entity @s SelectedItem.components.minecraft:custom_data{rblock_state:""} run function ts_stick:copy_mode/setblock/setblock_with_restricted_block_state with entity @s SelectedItem.components.minecraft:custom_data

execute if data entity @s SelectedItem.components.minecraft:custom_data{rblock_state:""} run function ts_stick:copy_mode/setblock/setblock with entity @s SelectedItem.components."minecraft:custom_data"


#check if the suppid setblock function is executed. I have no idea how to do this cleanly.
execute if score @s execute matches 0 if data entity @s SelectedItem.components."minecraft:custom_data".block_state run return run \
title @s actionbar {text:"ERROR: Invalid Block to SET",color:red}

execute if score @s execute matches 0 run \
title @s actionbar {text:"ERROR: Copy the block property first",color:red}