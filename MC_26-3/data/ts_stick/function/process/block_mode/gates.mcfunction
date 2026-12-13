scoreboard players add @s ts_gates 1
execute if score @s ts_gates matches 4.. run scoreboard players set @s ts_gates 1


execute if block ~ ~ ~ #minecraft:fence_gates[facing=north] if score @s ts_gates matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( North )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #minecraft:fence_gates[facing=south] if score @s ts_gates matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( South )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #minecraft:fence_gates[facing=west] if score @s ts_gates matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( West )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #minecraft:fence_gates[facing=east] if score @s ts_gates matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( East )","color":"white","bold": true,"italic":true}]

execute if block ~ ~ ~ #minecraft:fence_gates[in_wall=true] if score @s ts_gates matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"In_Wall","color":"white","bold":true},{"text":"( True )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #minecraft:fence_gates[in_wall=false] if score @s ts_gates matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"In_Wall","color":"white","bold":true},{"text":"( False )","color":"white","bold": true,"italic":true}]

execute if block ~ ~ ~ #minecraft:fence_gates[open=true] if score @s ts_gates matches 3 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Open","color":"white","bold":true},{"text":"( True )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #minecraft:fence_gates[open=false] if score @s ts_gates matches 3 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Open","color":"white","bold":true},{"text":"( False )","color":"white","bold": true,"italic":true}]

