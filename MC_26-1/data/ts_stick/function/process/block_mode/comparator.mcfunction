scoreboard players add @s ts_comparator 1
execute if score @s ts_comparator matches 4.. run scoreboard players set @s ts_comparator 1

execute if score @s ts_comparator matches 1 if block ~ ~ ~ minecraft:comparator[facing=north] run return run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( North )","color":"white","bold": true,"italic":true}]
execute if score @s ts_comparator matches 1 if block ~ ~ ~ minecraft:comparator[facing=east] run return run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( East )","color":"white","bold": true,"italic":true}]
execute if score @s ts_comparator matches 1 if block ~ ~ ~ minecraft:comparator[facing=west] run return run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( West )","color":"white","bold": true,"italic":true}]
execute if score @s ts_comparator matches 1 if block ~ ~ ~ minecraft:comparator[facing=south] run return run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( South )","color":"white","bold": true,"italic":true}]

execute if score @s ts_comparator matches 2 if block ~ ~ ~ minecraft:comparator[powered=true] run return run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Powered","color":"white","bold":true},{"text":"( True )","color":"white","bold": true,"italic":true}]
execute if score @s ts_comparator matches 2 if block ~ ~ ~ minecraft:comparator[powered=false] run return run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Powered","color":"white","bold":true},{"text":"( False )","color":"white","bold": true,"italic":true}]

execute if score @s ts_comparator matches 3 if block ~ ~ ~ minecraft:comparator[mode=compare] run return run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Mode","color":"white","bold":true},{"text":"( Compare )","color":"white","bold": true,"italic":true}]
execute if score @s ts_comparator matches 3 if block ~ ~ ~ minecraft:comparator[mode=subtract] run return run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Mode","color":"white","bold":true},{"text":"( Subtract )","color":"white","bold": true,"italic":true}]




