$setblock ~ ~ ~ $(id)[facing=$(facing),lit=$(lit)] strict


$execute if score @s ts_furnace matches 1 run title @s actionbar [{"text":"Facing = ","color":"white","bold":true},{"text":"$(facing)","color":"white","bold":true}]
$execute if score @s ts_furnace matches 2 run title @s actionbar [{"text":"Lit = ","color":"white","bold":true},{"text":"$(lit)","color":"white","bold":true}]

