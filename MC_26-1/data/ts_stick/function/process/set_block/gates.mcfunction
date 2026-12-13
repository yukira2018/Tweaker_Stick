$setblock ~ ~ ~ $(id)[facing=$(facing),in_wall=$(in_wall),open=$(open)] strict


$execute if score @s ts_gates matches 1 run title @s actionbar [{"text":"Facing = ","color":"white","bold":true},{"text":"$(facing)","color":"white","bold":true}]
$execute if score @s ts_gates matches 2 run title @s actionbar [{"text":"In_wall = ","color":"white","bold":true},{"text":"$(in_wall)","color":"white","bold":true}]
$execute if score @s ts_gates matches 3 run title @s actionbar [{"text":"Open = ","color":"white","bold":true},{"text":"$(open)","color":"white","bold":true}]

