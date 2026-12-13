$setblock ~ ~ ~ minecraft:barrel[facing=$(facing),open=$(open)] strict

$execute if entity @s[scores={ts_barrel=1}] run title @s actionbar [{"text":"Facing = ","color":"white","bold":true},{"text":"$(facing)","color":"white","bold":true}]
$execute if entity @s[scores={ts_barrel=2}] run title @s actionbar [{"text":"Open = ","color":"white","bold":true},{"text":"$(open)","color":"white","bold":true}]

