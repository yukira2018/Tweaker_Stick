scoreboard players add @s ts_dripleaf 1
execute if score @s ts_dripleaf matches 3.. run scoreboard players set @s ts_dripleaf 1

execute if block ~ ~ ~ minecraft:big_dripleaf[facing=north] if score @s ts_dripleaf matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( North )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:big_dripleaf[facing=south] if score @s ts_dripleaf matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( South )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:big_dripleaf[facing=west] if score @s ts_dripleaf matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( West )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:big_dripleaf[facing=east] if score @s ts_dripleaf matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( East )","color":"white","bold": true,"italic":true}]

execute if block ~ ~ ~ minecraft:big_dripleaf[tilt=none] if score @s ts_dripleaf matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Tilt","color":"white","bold":true},{"text":"( None )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:big_dripleaf[tilt=unstable] if score @s ts_dripleaf matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Tilt","color":"white","bold":true},{"text":"( Unstable )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:big_dripleaf[tilt=partial] if score @s ts_dripleaf matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Tilt","color":"white","bold":true},{"text":"( Partial )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:big_dripleaf[tilt=full] if score @s ts_dripleaf matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Tilt","color":"white","bold":true},{"text":"( Full )","color":"white","bold": true,"italic":true}]

