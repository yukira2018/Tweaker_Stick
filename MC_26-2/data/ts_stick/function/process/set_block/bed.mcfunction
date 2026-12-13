
$execute if score @s ts_bed matches 1 run title @s actionbar [{text:"Facing: ",bold:1b},{text:"$(facing)",bold:1b}]
$execute if score @s ts_bed matches 2 run title @s actionbar [{text:"Part: ",bold:1b},{text:"$(part)",bold:1b}]



$setblock ~ ~ ~ $(id)[facing="$(facing)",part="$(part)",occupied=$(occupied)] strict




