scoreboard players add @s ts_icicle 1
execute if score @s ts_icicle matches 4.. run scoreboard players set @s ts_icicle 1


execute if block ~ ~ ~ minecraft:icicle[thickness=tip] if score @s ts_icicle matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Thickness","color":"white","bold":true},{"text":"( Tip )","color":"white","bold":true}]
execute if block ~ ~ ~ minecraft:icicle[thickness=tip_merge] if score @s ts_icicle matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Thickness","color":"white","bold":true},{"text":"( Tip Merge )","color":"white","bold":true}]
execute if block ~ ~ ~ minecraft:icicle[thickness=frustum] if score @s ts_icicle matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Thickness","color":"white","bold":true},{"text":"( Frustum )","color":"white","bold":true}]
execute if block ~ ~ ~ minecraft:icicle[thickness=middle] if score @s ts_icicle matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Thickness","color":"white","bold":true},{"text":"( Middle )","color":"white","bold":true}]
execute if block ~ ~ ~ minecraft:icicle[thickness=base] if score @s ts_icicle matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Thickness","color":"white","bold":true},{"text":"( Base )","color":"white","bold":true}]
execute if block ~ ~ ~ minecraft:icicle[vertical_direction=up] if score @s ts_icicle matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Vertical Direction","color":"white","bold":true},{"text":"( Up )","color":"white","bold":true}]
execute if block ~ ~ ~ minecraft:icicle[vertical_direction=down] if score @s ts_icicle matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Vertical Direction","color":"white","bold":true},{"text":"( Down )","color":"white","bold":true}]

execute if block ~ ~ ~ minecraft:icicle[attached=true] if score @s ts_icicle matches 3 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Attached","color":"white","bold":true},{"text":"( True )","color":"white","bold":true}]
execute if block ~ ~ ~ minecraft:icicle[attached=false] if score @s ts_icicle matches 3 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Attached","color":"white","bold":true},{"text":"( False )","color":"white","bold":true}]
