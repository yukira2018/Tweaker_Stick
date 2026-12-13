$setblock ~ ~ ~ minecraft:tripwire_hook[facing=$(facing),powered=$(powered),attached=$(attached)] strict

$execute if score @s ts_tripwire matches 2 run title @s actionbar [{"text":"Powered = ","color":"white","bold":true},{"text":"$(powered)","color":"white","bold":true}]
$execute if score @s ts_tripwire matches 3 run title @s actionbar [{"text":"Attached = ","color":"white","bold":true},{"text":"$(attached)","color":"white","bold":true}]
$execute if score @s ts_tripwire matches 1 run title @s actionbar [{"text":"Facing = ","color":"white","bold":true},{"text":"$(facing)","color":"white","bold":true}]


