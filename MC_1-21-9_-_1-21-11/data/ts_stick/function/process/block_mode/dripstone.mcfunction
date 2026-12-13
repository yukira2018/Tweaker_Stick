scoreboard players add @s ts_dripstone 1
execute if score @s ts_dripstone matches 3.. run scoreboard players set @s ts_dripstone 1


execute if block ~ ~ ~ minecraft:pointed_dripstone[thickness=tip] if score @s ts_dripstone matches 1 run title @s actionbar [{"text":"Selecting:","color":"white","bold":false},{"text":"Thickness","color":"white","bold":true},{"text":"( Tip )","color":"white","bold":true}]
execute if block ~ ~ ~ minecraft:pointed_dripstone[thickness=tip_merge] if score @s ts_dripstone matches 1 run title @s actionbar [{"text":"Selecting:","color":"white","bold":false},{"text":"Thickness","color":"white","bold":true},{"text":"( Tip Merge )","color":"white","bold":true}]
execute if block ~ ~ ~ minecraft:pointed_dripstone[thickness=frustum] if score @s ts_dripstone matches 1 run title @s actionbar [{"text":"Selecting:","color":"white","bold":false},{"text":"Thickness","color":"white","bold":true},{"text":"( Frustum )","color":"white","bold":true}]
execute if block ~ ~ ~ minecraft:pointed_dripstone[thickness=middle] if score @s ts_dripstone matches 1 run title @s actionbar [{"text":"Selecting:","color":"white","bold":false},{"text":"Thickness","color":"white","bold":true},{"text":"( Middle )","color":"white","bold":true}]
execute if block ~ ~ ~ minecraft:pointed_dripstone[thickness=base] if score @s ts_dripstone matches 1 run title @s actionbar [{"text":"Selecting:","color":"white","bold":false},{"text":"Thickness","color":"white","bold":true},{"text":"( Base )","color":"white","bold":true}]
execute if block ~ ~ ~ minecraft:pointed_dripstone[vertical_direction=up] if score @s ts_dripstone matches 2 run title @s actionbar [{"text":"Selecting:","color":"white","bold":false},{"text":"Vertical Direction","color":"white","bold":true},{"text":"( Up )","color":"white","bold":true}]
execute if block ~ ~ ~ minecraft:pointed_dripstone[vertical_direction=down] if score @s ts_dripstone matches 2 run title @s actionbar [{"text":"Selecting:","color":"white","bold":false},{"text":"Vertical Direction","color":"white","bold":true},{"text":"( Down )","color":"white","bold":true}]
