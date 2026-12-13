scoreboard players add @s ts_grindstone 1
execute if score @s ts_grindstone matches 3.. run scoreboard players set @s ts_grindstone 1

execute if score @s ts_grindstone matches 1 if block ~ ~ ~ minecraft:grindstone[face=wall] run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Face","color":"white","bold":true},{"text":"( Wall )","color":"white","bold": true,"italic":true}]
execute if score @s ts_grindstone matches 1 if block ~ ~ ~ minecraft:grindstone[face=floor] run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Face","color":"white","bold":true},{"text":"( Floor )","color":"white","bold": true,"italic":true}]
execute if score @s ts_grindstone matches 1 if block ~ ~ ~ minecraft:grindstone[face=ceiling] run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Face","color":"white","bold":true},{"text":"( Ceiling )","color":"white","bold": true,"italic":true}]

execute if score @s ts_grindstone matches 2 if block ~ ~ ~ minecraft:grindstone[facing=north] run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( North )","color":"white","bold": true,"italic":true}]
execute if score @s ts_grindstone matches 2 if block ~ ~ ~ minecraft:grindstone[facing=east] run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( East )","color":"white","bold": true,"italic":true}]
execute if score @s ts_grindstone matches 2 if block ~ ~ ~ minecraft:grindstone[facing=west] run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( West )","color":"white","bold": true,"italic":true}]
execute if score @s ts_grindstone matches 2 if block ~ ~ ~ minecraft:grindstone[facing=south] run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( South )","color":"white","bold": true,"italic":true}]

