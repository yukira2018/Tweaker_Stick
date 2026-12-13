#tellraw @a "set"

$setblock ~ ~ ~ minecraft:leaf_litter[facing=$(facing),segment_amount=$(segment_amount)] strict

$title @s actionbar [{"text":"Facing = ","color":"white","bold":true},{"text":"$(facing)","color":"white","bold":true}]
