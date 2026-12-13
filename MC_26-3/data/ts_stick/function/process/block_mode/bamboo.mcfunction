scoreboard players add @s ts_bamboo 1
execute if score @s ts_bamboo matches 3.. run scoreboard players set @s ts_bamboo 1

execute if block ~ ~ ~ minecraft:bamboo[leaves=none] if score @s ts_bamboo matches 1 run title @s actionbar [{"text":"Selected: ","color":"white","bold":false},{"text":"Leaves","color":"white","bold":true},{"text":"( None )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:bamboo[leaves=small] if score @s ts_bamboo matches 1 run title @s actionbar [{"text":"Selected: ","color":"white","bold":false},{"text":"Leaves","color":"white","bold":true},{"text":"( Small )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:bamboo[leaves=large] if score @s ts_bamboo matches 1 run title @s actionbar [{"text":"Selected: ","color":"white","bold":false},{"text":"Leaves","color":"white","bold":true},{"text":"( Large )","color":"white","bold": true,"italic":true}]

execute if block ~ ~ ~ minecraft:bamboo[age=0] if score @s ts_bamboo matches 2 run title @s actionbar [{"text":"Selected: ","color":"white","bold":false},{"text":"Age","color":"white","bold":true},{"text":"( 0 )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:bamboo[age=1] if score @s ts_bamboo matches 2 run title @s actionbar [{"text":"Selected: ","color":"white","bold":false},{"text":"Age","color":"white","bold":true},{"text":"( 1 )","color":"white","bold": true,"italic":true}]
