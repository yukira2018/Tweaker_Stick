$setblock ~ ~ ~ $(id)[facing=$(facing),half=$(half),open=$(open),waterlogged=$(waterlogged),powered=$(powered)] strict


$execute if score @s ts_trapdoor matches 1 run title @s actionbar [{text:"Facing = ",color:"white",bold:1b},{text:"$(facing)",color:"white",bold:1b}]
$execute if score @s ts_trapdoor matches 2 run title @s actionbar [{text:"Half = ",color:"white",bold:1b},{text:"$(half)",color:"white",bold:1b}]
$execute if score @s ts_trapdoor matches 3 run title @s actionbar [{text:"Open = ",color:"white",bold:1b},{text:"$(open)",color:"white",bold:1b}]

