scoreboard players add @s ts_rs 1
execute if score @s ts_rs matches 4.. run scoreboard players set @s ts_rs 1


execute if block ~ ~ ~ #ts_stick:ts_rs[facing=north] if score @s ts_rs matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( North )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_rs[facing=south] if score @s ts_rs matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( South )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_rs[facing=west] if score @s ts_rs matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( West )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_rs[facing=east] if score @s ts_rs matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( East )","color":"white","bold": true,"italic":true}]

execute if block ~ ~ ~ #ts_stick:ts_rs[face=ceiling] if score @s ts_rs matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Face","color":"white","bold":true},{"text":"( Ceiling )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_rs[face=floor] if score @s ts_rs matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Face","color":"white","bold":true},{"text":"( Floor )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_rs[face=wall] if score @s ts_rs matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Face","color":"white","bold":true},{"text":"( Wall )","color":"white","bold": true,"italic":true}]

execute if block ~ ~ ~ #ts_stick:ts_rs[Powered=true] if score @s ts_rs matches 3 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Powered","color":"white","bold":true},{"text":"( True )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_rs[Powered=false] if score @s ts_rs matches 3 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Powered","color":"white","bold":true},{"text":"( False )","color":"white","bold": true,"italic":true}]
