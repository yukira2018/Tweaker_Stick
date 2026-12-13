$setblock ~ ~ ~ $(id)[facing=$(facing),face=$(face),powered=$(powered)] strict



#$execute if block ~ ~ ~ minecraft:lever run setblock ~ ~ ~ minecraft:lever[facing=$(facing),face=$(face)] strict


$execute if score @s ts_rs matches 1 run title @s actionbar [{"text":"Facing = ","color":"white","bold":true},{"text":"$(facing)","color":"white","bold":true}]
$execute if score @s ts_rs matches 2 run title @s actionbar [{"text":"Face = ","color":"white","bold":true},{"text":"$(face)","color":"white","bold":true}]
$execute if score @s ts_rs matches 3 run title @s actionbar [{"text":"Powered = ","color":"white","bold":true},{"text":"$(powered)","color":"white","bold":true}]

