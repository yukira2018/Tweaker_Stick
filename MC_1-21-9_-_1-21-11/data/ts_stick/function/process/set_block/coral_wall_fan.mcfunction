$execute if block ~ ~ ~ minecraft:tube_coral_wall_fan run setblock ~ ~ ~ minecraft:tube_coral_wall_fan[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:brain_coral_wall_fan run setblock ~ ~ ~ minecraft:brain_coral_wall_fan[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:bubble_coral_wall_fan run setblock ~ ~ ~ minecraft:bubble_coral_wall_fan[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:fire_coral_wall_fan run setblock ~ ~ ~ minecraft:fire_coral_wall_fan[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:horn_coral_wall_fan run setblock ~ ~ ~ minecraft:tube_coral_wall_fan[facing=$(facing),waterlogged=$(waterlogged)] strict

$execute if block ~ ~ ~ minecraft:dead_tube_coral_wall_fan run setblock ~ ~ ~ minecraft:dead_tube_coral_wall_fan[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:dead_brain_coral_wall_fan run setblock ~ ~ ~ minecraft:dead_brain_coral_wall_fan[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:dead_bubble_coral_wall_fan run setblock ~ ~ ~ minecraft:dead_bubble_coral_wall_fan[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:dead_fire_coral_wall_fan run setblock ~ ~ ~ minecraft:dead_fire_coral_wall_fan[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:dead_horn_coral_wall_fan run setblock ~ ~ ~ minecraft:dead_tube_coral_wall_fan[facing=$(facing),waterlogged=$(waterlogged)] strict

$title @s actionbar [{text:"Facing = ",color:"white",bold:1b},{text:"$(facing)",color:"white",bold:1b}]
