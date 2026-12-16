#tellraw @s "DEBUG:set_block w/restricted"


$setblock ~ ~ ~ $(copied_id)[$(block_state),$(rblock_state)] strict

title @s actionbar {text:"Set block properties to: ",extra:[{nbt:"SelectedItem.components.minecraft:custom_data.copied_id",entity:"@s"}]}

scoreboard players set @s execute 1
