#summon marker
$execute align xyz run summon minecraft:marker ~ ~ ~ {Tags:["ts_block_select"],data:{owner:{UUID:$(UUID)}}}


#summon Interaction
$execute align xyz positioned ~0.5 ~-0.005 ~0.5 run summon interaction ~ ~ ~ {width:1.01f,height:1.01f,Tags:["ts_block_select"],data:{owner:{UUID:$(UUID)}}}

#summon block display
#execute if Selection view is OFF
$execute if score @p[nbt={UUID:$(UUID)}] selection_view matches 1.. align xyz positioned ~0.5 ~0.5 ~0.5 run return run \
summon block_display ~ ~ ~ \
{Tags:["ts_block_select"],data:{owner:{UUID:$(UUID)}},brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.505f,-0.505f,-0.505f],scale:[1.01f,1.01f,1.01f]}}

#execute if Selection view is ON
$execute align xyz positioned ~0.5 ~0.5 ~0.5 run \
    summon block_display ~ ~ ~ \
    {Tags:["ts_block_select"],data:{owner:{UUID:$(UUID)}},brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.505f,-0.505f,-0.505f],scale:[1.01f,1.01f,1.01f]},block_state:{Name:"minecraft:red_stained_glass"}}


$execute if block ~ ~ ~ #ts_stick:supported_blocks unless block ~ ~ ~ #minecraft:slabs[type=double] run data modify entity @n[type=block_display,tag=ts_block_select,nbt={data:{owner:{UUID:$(UUID)}}}] block_state.Name set value "minecraft:glass"
#$execute if block ~ ~ ~ #ts_stick:supported_blocks unless block ~ ~ ~ #minecraft:slabs[type=double] run data merge entity @n[type=block_display,tag=ts_block_select,nbt={data:{owner:{UUID:$(UUID)}}}] {block_state:{Name:"minecraft:glass"},glow_color_override:8439583}

#$execute unless block ~ ~ ~ #ts_stick:supported_blocks unless block ~ ~ ~ #minecraft:slabs[type=double] as @e[distance=..1.5,type=block_display,tag=ts_block_select,nbt={data:{owner:{UUID:$(UUID)}}}] at @s run function ts_stick:raycast_v3/block_selected/non_supported_blocks

#$execute if block ~ ~ ~ #minecraft:slabs[type=double] run execute as @e[distance=..1.5,type=block_display,tag=ts_block_select,nbt={data:{owner:{UUID:$(UUID)}}}] at @s run function ts_stick:raycast_v3/block_selected/non_supported_blocks

title @s actionbar "summon"
