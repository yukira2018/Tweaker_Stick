$setblock ~ ~ ~ $(id)[attached=$(attached),rotation=$(rotation),waterlogged=$(waterlogged)] strict



$execute if entity @s[scores={ts_ceiling_signs=1}] run title @s actionbar [{text:"Attached: ",bold:1b},{text:"$(attached)",bold:1b}]
$execute if entity @s[scores={ts_ceiling_signs=2}] run title @s actionbar [{text:"Rotation: ",bold:1b},{text:"$(rotation)",bold:1b}]
