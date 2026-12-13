$execute if block ~ ~ ~ minecraft:stone_button run setblock ~ ~ ~ minecraft:stone_button[facing=$(facing),face=$(face)] strict
$execute if block ~ ~ ~ minecraft:polished_blackstone_button run setblock ~ ~ ~ minecraft:polished_blackstone_button[facing=$(facing),face=$(face)] strict
$execute if block ~ ~ ~ minecraft:oak_button run setblock ~ ~ ~ minecraft:oak_button[facing=$(facing),face=$(face)] strict
$execute if block ~ ~ ~ minecraft:spruce_button run setblock ~ ~ ~ minecraft:spruce_button[facing=$(facing),face=$(face)] strict
$execute if block ~ ~ ~ minecraft:birch_button run setblock ~ ~ ~ minecraft:birch_button[facing=$(facing),face=$(face)] strict
$execute if block ~ ~ ~ minecraft:jungle_button run setblock ~ ~ ~ minecraft:jungle_button[facing=$(facing),face=$(face)] strict
$execute if block ~ ~ ~ minecraft:acacia_button run setblock ~ ~ ~ minecraft:acacia_button[facing=$(facing),face=$(face)] strict
$execute if block ~ ~ ~ minecraft:dark_oak_button run setblock ~ ~ ~ minecraft:dark_oak_button[facing=$(facing),face=$(face)] strict
$execute if block ~ ~ ~ minecraft:pale_oak_button run setblock ~ ~ ~ minecraft:pale_oak_button[facing=$(facing),face=$(face)] strict
$execute if block ~ ~ ~ minecraft:crimson_button run setblock ~ ~ ~ minecraft:crimson_button[facing=$(facing),face=$(face)] strict
$execute if block ~ ~ ~ minecraft:warped_button run setblock ~ ~ ~ minecraft:warped_button[facing=$(facing),face=$(face)] strict
$execute if block ~ ~ ~ minecraft:mangrove_button run setblock ~ ~ ~ minecraft:mangrove_button[facing=$(facing),face=$(face)] strict
$execute if block ~ ~ ~ minecraft:bamboo_button run setblock ~ ~ ~ minecraft:bamboo_button[facing=$(facing),face=$(face)] strict
$execute if block ~ ~ ~ minecraft:cherry_button run setblock ~ ~ ~ minecraft:cherry_button[facing=$(facing),face=$(face)] strict
$execute if block ~ ~ ~ minecraft:lever run setblock ~ ~ ~ minecraft:lever[facing=$(facing),face=$(face)] strict


$execute if score @s ts_rs matches 1 run title @s actionbar [{"text":"Facing = ","color":"white","bold":true},{"text":"$(facing)","color":"white","bold":true}]
$execute if score @s ts_rs matches 2 run title @s actionbar [{"text":"Face = ","color":"white","bold":true},{"text":"$(face)","color":"white","bold":true}]

