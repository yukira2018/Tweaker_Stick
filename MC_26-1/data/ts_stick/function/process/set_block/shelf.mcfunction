$setblock ~ ~ ~ $(id)[facing=$(facing),powered=$(powered),side_chain=$(side_chain),waterlogged=$(waterlogged),] strict



$execute if entity @s[scores={ts_shelf=1}] run title @s actionbar [{text:"Facing: ",bold:1b},{text:"$(facing)",bold:1b}]
$execute if entity @s[scores={ts_shelf=4}] run title @s actionbar [{text:"Side_chain: ",bold:1b},{text:"$(side_chain)",bold:1b}]
$execute if entity @s[scores={ts_shelf=3}] run title @s actionbar [{text:"Powered: ",bold:1b},{text:"$(powered)",bold:1b}]

