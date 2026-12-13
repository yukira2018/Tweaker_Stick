scoreboard players add @s ts_furnace 1
execute if score @s ts_furnace matches 3.. run scoreboard players set @s ts_furnace 1


execute if block ~ ~ ~ #ts_stick:ts_furnace[facing=north] if score @s ts_furnace matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( North )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_furnace[facing=south] if score @s ts_furnace matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( South )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_furnace[facing=west] if score @s ts_furnace matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( West )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_furnace[facing=east] if score @s ts_furnace matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( East )","color":"white","bold": true,"italic":true}]

execute if block ~ ~ ~ #ts_stick:ts_furnace[lit=true] if score @s ts_furnace matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Lit","color":"white","bold":true},{"text":"( True )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_furnace[lit=false] if score @s ts_furnace matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Lit","color":"white","bold":true},{"text":"( False )","color":"white","bold": true,"italic":true}]

