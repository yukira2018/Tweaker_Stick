#tellraw @s "DEBUG:set_block"

$setblock ~ ~ ~ $(copied_id)[$(block_state)] strict

scoreboard players set @s execute 1

#title @s actionbar {text:"ERROR:Coppied block does not match to the block that you are trying to set",color:red}