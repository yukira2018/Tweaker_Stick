$execute if block ~ ~ ~ minecraft:acacia_shelf run setblock ~ ~ ~ minecraft:acacia_shelf[facing=$(facing),powered=$(powered),side_chain=$(side_chain),waterlogged=$(waterlogged),] strict
$execute if block ~ ~ ~ minecraft:bamboo_shelf run setblock ~ ~ ~ minecraft:bamboo_shelf[facing=$(facing),powered=$(powered),side_chain=$(side_chain),waterlogged=$(waterlogged),] strict
$execute if block ~ ~ ~ minecraft:birch_shelf run setblock ~ ~ ~ minecraft:birch_shelf[facing=$(facing),powered=$(powered),side_chain=$(side_chain),waterlogged=$(waterlogged),] strict
$execute if block ~ ~ ~ minecraft:cherry_shelf run setblock ~ ~ ~ minecraft:cherry_shelf[facing=$(facing),powered=$(powered),side_chain=$(side_chain),waterlogged=$(waterlogged),] strict
$execute if block ~ ~ ~ minecraft:crimson_shelf run setblock ~ ~ ~ minecraft:crimson_shelf[facing=$(facing),powered=$(powered),side_chain=$(side_chain),waterlogged=$(waterlogged),] strict
$execute if block ~ ~ ~ minecraft:dark_oak_shelf run setblock ~ ~ ~ minecraft:dark_oak_shelf[facing=$(facing),powered=$(powered),side_chain=$(side_chain),waterlogged=$(waterlogged),] strict
$execute if block ~ ~ ~ minecraft:jungle_shelf run setblock ~ ~ ~ minecraft:jungle_shelf[facing=$(facing),powered=$(powered),side_chain=$(side_chain),waterlogged=$(waterlogged),] strict
$execute if block ~ ~ ~ minecraft:mangrove_shelf run setblock ~ ~ ~ minecraft:mangrove_shelf[facing=$(facing),powered=$(powered),side_chain=$(side_chain),waterlogged=$(waterlogged),] strict
$execute if block ~ ~ ~ minecraft:oak_shelf run setblock ~ ~ ~ minecraft:oak_shelf[facing=$(facing),powered=$(powered),side_chain=$(side_chain),waterlogged=$(waterlogged),] strict
$execute if block ~ ~ ~ minecraft:pale_oak_shelf run setblock ~ ~ ~ minecraft:pale_oak_shelf[facing=$(facing),powered=$(powered),side_chain=$(side_chain),waterlogged=$(waterlogged),] strict
$execute if block ~ ~ ~ minecraft:spruce_shelf run setblock ~ ~ ~ minecraft:spruce_shelf[facing=$(facing),powered=$(powered),side_chain=$(side_chain),waterlogged=$(waterlogged),] strict
$execute if block ~ ~ ~ minecraft:warped_shelf run setblock ~ ~ ~ minecraft:warped_shelf[facing=$(facing),powered=$(powered),side_chain=$(side_chain),waterlogged=$(waterlogged),] strict

$execute if entity @s[scores={ts_shelf=1}] run title @s actionbar [{text:"Facing: ",bold:1b},{text:"$(facing)",bold:1b}]
$execute if entity @s[scores={ts_shelf=4}] run title @s actionbar [{text:"Side_chain: ",bold:1b},{text:"$(side_chain)",bold:1b}]
$execute if entity @s[scores={ts_shelf=3}] run title @s actionbar [{text:"Powered: ",bold:1b},{text:"$(powered)",bold:1b}]

