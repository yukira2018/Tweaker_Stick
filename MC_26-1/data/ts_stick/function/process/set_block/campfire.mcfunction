
$execute if score @s ts_campfire matches 1 run title @s actionbar [{text:"Facing: ",bold:1b},{text:"$(facing)",bold:1b}]
$execute if score @s ts_campfire matches 2 run title @s actionbar [{text:"Lit: ",bold:1b},{text:"$(lit)",bold:1b}]
$execute if score @s ts_campfire matches 3 run title @s actionbar [{text:"Signal_fire: ",bold:1b},{text:"$(signal_fire)",bold:1b}]



$setblock ~ ~ ~ $(id)[facing="$(facing)",lit="$(lit)",signal_fire="$(signal_fire)",waterlogged="$(waterlogged)"] strict




