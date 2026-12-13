$execute if block ~ ~ ~ minecraft:oak_hanging_sign run setblock ~ ~ ~ minecraft:oak_hanging_sign[attached=$(attached),rotation=$(rotation),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:spruce_hanging_sign run setblock ~ ~ ~ minecraft:spruce_hanging_sign[attached=$(attached),rotation=$(rotation),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:birch_hanging_sign run setblock ~ ~ ~ minecraft:birch_hanging_sign[attached=$(attached),rotation=$(rotation),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:acacia_hanging_sign run setblock ~ ~ ~ minecraft:acacia_hanging_sign[attached=$(attached),rotation=$(rotation),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:cherry_hanging_sign run setblock ~ ~ ~ minecraft:cherry_hanging_sign[attached=$(attached),rotation=$(rotation),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:jungle_hanging_sign run setblock ~ ~ ~ minecraft:jungle_hanging_sign[attached=$(attached),rotation=$(rotation),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:dark_oak_hanging_sign run setblock ~ ~ ~ minecraft:dark_oak_hanging_sign[attached=$(attached),rotation=$(rotation),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:pale_oak_hanging_sign run setblock ~ ~ ~ minecraft:pale_oak_hanging_sign[attached=$(attached),rotation=$(rotation),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:crimson_hanging_sign run setblock ~ ~ ~ minecraft:crimson_hanging_sign[attached=$(attached),rotation=$(rotation),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:warped_hanging_sign run setblock ~ ~ ~ minecraft:warped_hanging_sign[attached=$(attached),rotation=$(rotation),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:mangrove_hanging_sign run setblock ~ ~ ~ minecraft:mangrove_hanging_sign[attached=$(attached),rotation=$(rotation),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:bamboo_hanging_sign run setblock ~ ~ ~ minecraft:bamboo_hanging_sign[attached=$(attached),rotation=$(rotation),waterlogged=$(waterlogged)] strict

$execute if entity @s[scores={ts_ceiling_signs=1}] run title @s actionbar [{text:"Attached: ",bold:1b},{text:"$(attached)",bold:1b}]
$execute if entity @s[scores={ts_ceiling_signs=2}] run title @s actionbar [{text:"Rotation: ",bold:1b},{text:"$(rotation)",bold:1b}]
