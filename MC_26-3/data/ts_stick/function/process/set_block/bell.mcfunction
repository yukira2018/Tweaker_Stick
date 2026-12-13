$setblock ~ ~ ~ minecraft:bell[attachment=$(attachment),facing=$(facing)] strict

$execute if entity @s[scores={ts_bell=1}] run title @s actionbar [{text:"Attachment: ",bold:1b},{text:"$(attachment)",bold:1b}]
$execute if entity @s[scores={ts_bell=2}] run title @s actionbar [{text:"Facing: ",bold:1b},{text:"$(facing)",bold:1b}]
