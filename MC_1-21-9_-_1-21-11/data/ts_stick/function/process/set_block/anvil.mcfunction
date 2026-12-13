$execute if block ~ ~ ~ minecraft:anvil run setblock ~ ~ ~ minecraft:anvil[facing=$(facing)] strict
$execute if block ~ ~ ~ minecraft:chipped_anvil run setblock ~ ~ ~ minecraft:chipped_anvil[facing=$(facing)] strict
$execute if block ~ ~ ~ minecraft:damaged_anvil run setblock ~ ~ ~ minecraft:damaged_anvil[facing=$(facing)] strict

$title @s actionbar [{text:"Facing = ",color:"white",bold:1b},{text:"$(facing)",color:"white",bold:1b}]
