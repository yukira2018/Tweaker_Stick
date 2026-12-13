$execute if block ~ ~ ~ minecraft:amethyst_cluster run setblock ~ ~ ~ minecraft:amethyst_cluster[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:small_amethyst_bud run setblock ~ ~ ~ minecraft:small_amethyst_bud[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:medium_amethyst_bud run setblock ~ ~ ~ minecraft:medium_amethyst_bud[facing=$(facing),waterlogged=$(waterlogged)] strict
$execute if block ~ ~ ~ minecraft:large_amethyst_bud run setblock ~ ~ ~ minecraft:large_amethyst_bud[facing=$(facing),waterlogged=$(waterlogged)] strict


$title @s actionbar [{"text":"Facing = ","color":"white","bold":true},{"text":"$(facing)","color":"white","bold":true}]

