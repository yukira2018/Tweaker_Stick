$execute if block ~ ~ ~ minecraft:acacia_fence_gate run setblock ~ ~ ~ minecraft:acacia_fence_gate[facing=$(facing),in_wall=$(in_wall),open=$(open)] strict
$execute if block ~ ~ ~ minecraft:birch_fence_gate run setblock ~ ~ ~ minecraft:birch_fence_gate[facing=$(facing),in_wall=$(in_wall),open=$(open)] strict
$execute if block ~ ~ ~ minecraft:dark_oak_fence_gate run setblock ~ ~ ~ minecraft:dark_oak_fence_gate[facing=$(facing),in_wall=$(in_wall),open=$(open)] strict
$execute if block ~ ~ ~ minecraft:pale_oak_fence_gate run setblock ~ ~ ~ minecraft:pale_oak_fence_gate[facing=$(facing),in_wall=$(in_wall),open=$(open)] strict
$execute if block ~ ~ ~ minecraft:jungle_fence_gate run setblock ~ ~ ~ minecraft:jungle_fence_gate[facing=$(facing),in_wall=$(in_wall),open=$(open)] strict
$execute if block ~ ~ ~ minecraft:oak_fence_gate run setblock ~ ~ ~ minecraft:oak_fence_gate[facing=$(facing),in_wall=$(in_wall),open=$(open)] strict
$execute if block ~ ~ ~ minecraft:spruce_fence_gate run setblock ~ ~ ~ minecraft:spruce_fence_gate[facing=$(facing),in_wall=$(in_wall),open=$(open)] strict
$execute if block ~ ~ ~ minecraft:crimson_fence_gate run setblock ~ ~ ~ minecraft:crimson_fence_gate[facing=$(facing),in_wall=$(in_wall),open=$(open)] strict
$execute if block ~ ~ ~ minecraft:warped_fence_gate run setblock ~ ~ ~ minecraft:warped_fence_gate[facing=$(facing),in_wall=$(in_wall),open=$(open)] strict
$execute if block ~ ~ ~ minecraft:mangrove_fence_gate run setblock ~ ~ ~ minecraft:mangrove_fence_gate[facing=$(facing),in_wall=$(in_wall),open=$(open)] strict
$execute if block ~ ~ ~ minecraft:bamboo_fence_gate run setblock ~ ~ ~ minecraft:bamboo_fence_gate[facing=$(facing),in_wall=$(in_wall),open=$(open)] strict
$execute if block ~ ~ ~ minecraft:cherry_fence_gate run setblock ~ ~ ~ minecraft:cherry_fence_gate[facing=$(facing),in_wall=$(in_wall),open=$(open)] strict


$execute if score @s ts_gates matches 1 run title @s actionbar [{"text":"Facing = ","color":"white","bold":true},{"text":"$(facing)","color":"white","bold":true}]
$execute if score @s ts_gates matches 2 run title @s actionbar [{"text":"In_wall = ","color":"white","bold":true},{"text":"$(in_wall)","color":"white","bold":true}]
$execute if score @s ts_gates matches 3 run title @s actionbar [{"text":"Open = ","color":"white","bold":true},{"text":"$(open)","color":"white","bold":true}]

