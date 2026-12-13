#tellraw @a "set"

$setblock ~ ~ ~ $(id)[rotation=$(rotation),waterlogged=$(waterlogged)] strict

$title @s actionbar [{text:"Rotation: ",bold:1b},{text:"$(rotation)",bold:1b}]

