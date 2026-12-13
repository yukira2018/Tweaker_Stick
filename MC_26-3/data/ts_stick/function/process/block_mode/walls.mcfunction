scoreboard players add @s ts_walls 1
execute if score @s ts_walls matches 6.. run scoreboard players set @s ts_walls 1


execute if block ~ ~ ~ #ts_stick:ts_walls[west=none] if score @s ts_walls matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"West","color":"white","bold":true},{"text":"( None )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_walls[west=low] if score @s ts_walls matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"West","color":"white","bold":true},{"text":"( Low )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_walls[west=tall] if score @s ts_walls matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"West","color":"white","bold":true},{"text":"( Tall )","color":"white","bold":true,"italic":true}]

execute if block ~ ~ ~ #ts_stick:ts_walls[east=none] if score @s ts_walls matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"East","color":"white","bold":true},{"text":"( None )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_walls[east=low] if score @s ts_walls matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"East","color":"white","bold":true},{"text":"( Low )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_walls[east=tall] if score @s ts_walls matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"East","color":"white","bold":true},{"text":"( Tall )","color":"white","bold":true,"italic":true}]

execute if block ~ ~ ~ #ts_stick:ts_walls[north=none] if score @s ts_walls matches 3 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"North","color":"white","bold":true},{"text":"( None )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_walls[north=low] if score @s ts_walls matches 3 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"North","color":"white","bold":true},{"text":"( Low )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_walls[north=tall] if score @s ts_walls matches 3 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"North","color":"white","bold":true},{"text":"( Tall )","color":"white","bold":true,"italic":true}]

execute if block ~ ~ ~ #ts_stick:ts_walls[south=none] if score @s ts_walls matches 4 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"South","color":"white","bold":true},{"text":"( None )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_walls[south=low] if score @s ts_walls matches 4 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"South","color":"white","bold":true},{"text":"( Low )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_walls[south=tall] if score @s ts_walls matches 4 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"South","color":"white","bold":true},{"text":"( Tall )","color":"white","bold":true,"italic":true}]

execute if block ~ ~ ~ #ts_stick:ts_walls[up=false] if score @s ts_walls matches 5 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Up","color":"white","bold":true},{"text":"( False )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_walls[up=true] if score @s ts_walls matches 5 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Up","color":"white","bold":true},{"text":"( True )","color":"white","bold":true,"italic":true}]

