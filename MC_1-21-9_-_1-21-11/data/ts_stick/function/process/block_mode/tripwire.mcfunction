scoreboard players add @s ts_tripwire 1
execute if score @s ts_tripwire matches 4.. run scoreboard players set @s ts_tripwire 1

execute if block ~ ~ ~ minecraft:tripwire_hook[facing=north] if score @s ts_tripwire matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( North )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:tripwire_hook[facing=south] if score @s ts_tripwire matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( South )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:tripwire_hook[facing=west] if score @s ts_tripwire matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( West )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:tripwire_hook[facing=east] if score @s ts_tripwire matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( East )","color":"white","bold": true,"italic":true}]

execute if block ~ ~ ~ minecraft:tripwire_hook[powered=true] if score @s ts_tripwire matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Powered","color":"white","bold":true},{"text":"( True )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:tripwire_hook[powered=false] if score @s ts_tripwire matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Powered","color":"white","bold":true},{"text":"( False )","color":"white","bold": true,"italic":true}]

execute if block ~ ~ ~ minecraft:tripwire_hook[attached=true] if score @s ts_tripwire matches 3 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Attached","color":"white","bold":true},{"text":"( True )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ minecraft:tripwire_hook[attached=false] if score @s ts_tripwire matches 3 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Attached","color":"white","bold":true},{"text":"( False )","color":"white","bold": true,"italic":true}]


