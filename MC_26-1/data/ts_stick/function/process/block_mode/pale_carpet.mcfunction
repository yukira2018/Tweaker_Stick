scoreboard players add @s ts_pale_moss_carpet 1
execute if score @s ts_pale_moss_carpet matches 6.. run scoreboard players set @s ts_pale_moss_carpet 1

execute if block ~ ~ ~ minecraft:pale_moss_carpet[bottom=false] if score @s ts_pale_moss_carpet matches 1 run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Bottom","color":"white","bold":true},{"text":"( False )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ minecraft:pale_moss_carpet[bottom=true] if score @s ts_pale_moss_carpet matches 1 run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Bottom","color":"white","bold":true},{"text":"( True )","color":"white","bold":true,"italic":true}]

execute if block ~ ~ ~ minecraft:pale_moss_carpet[east=none] if score @s ts_pale_moss_carpet matches 2 run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"East","color":"white","bold":true},{"text":"( None )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ minecraft:pale_moss_carpet[east=low] if score @s ts_pale_moss_carpet matches 2 run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"East","color":"white","bold":true},{"text":"( Low )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ minecraft:pale_moss_carpet[east=tall] if score @s ts_pale_moss_carpet matches 2 run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"East","color":"white","bold":true},{"text":"( Tall )","color":"white","bold":true,"italic":true}]

execute if block ~ ~ ~ minecraft:pale_moss_carpet[north=none] if score @s ts_pale_moss_carpet matches 3 run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"North","color":"white","bold":true},{"text":"( None )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ minecraft:pale_moss_carpet[north=low] if score @s ts_pale_moss_carpet matches 3 run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"North","color":"white","bold":true},{"text":"( Low )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ minecraft:pale_moss_carpet[north=tall] if score @s ts_pale_moss_carpet matches 3 run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"North","color":"white","bold":true},{"text":"( Tall )","color":"white","bold":true,"italic":true}]

execute if block ~ ~ ~ minecraft:pale_moss_carpet[south=none] if score @s ts_pale_moss_carpet matches 4 run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"South","color":"white","bold":true},{"text":"( None )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ minecraft:pale_moss_carpet[south=low] if score @s ts_pale_moss_carpet matches 4 run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"South","color":"white","bold":true},{"text":"( Low )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ minecraft:pale_moss_carpet[south=tall] if score @s ts_pale_moss_carpet matches 4 run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"South","color":"white","bold":true},{"text":"( Tall )","color":"white","bold":true,"italic":true}]

execute if block ~ ~ ~ minecraft:pale_moss_carpet[west=none] if score @s ts_pale_moss_carpet matches 5 run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"West","color":"white","bold":true},{"text":"( None )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ minecraft:pale_moss_carpet[west=low] if score @s ts_pale_moss_carpet matches 5 run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"West","color":"white","bold":true},{"text":"( Low )","color":"white","bold":true,"italic":true}]
execute if block ~ ~ ~ minecraft:pale_moss_carpet[west=tall] if score @s ts_pale_moss_carpet matches 5 run \
    title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"West","color":"white","bold":true},{"text":"( Tall )","color":"white","bold":true,"italic":true}]
