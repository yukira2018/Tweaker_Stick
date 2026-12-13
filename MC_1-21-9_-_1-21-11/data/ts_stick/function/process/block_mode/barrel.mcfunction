scoreboard players add @s ts_barrel 1
execute if score @s ts_barrel matches 3.. run scoreboard players set @s ts_barrel 1

execute if block ~ ~ ~ minecraft:barrel[facing=north] if score @s ts_barrel matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( North )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:barrel[facing=south] if score @s ts_barrel matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( South )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:barrel[facing=west] if score @s ts_barrel matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( West )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:barrel[facing=east] if score @s ts_barrel matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( East )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:barrel[facing=up] if score @s ts_barrel matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( Up )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:barrel[facing=down] if score @s ts_barrel matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( Down )","color":"white","bold": true,"italic":true}]

execute if block ~ ~ ~ minecraft:barrel[open=true] if score @s ts_barrel matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Open","color":"white","bold":true},{"text":"( True )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:barrel[open=false] if score @s ts_barrel matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Open","color":"white","bold":true},{"text":"( False )","color":"white","bold": true,"italic":true}]

