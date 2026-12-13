scoreboard players add @s ts_stairs 1
execute if score @s ts_stairs matches 4.. run scoreboard players set @s ts_stairs 1


execute if block ~ ~ ~ #ts_stick:ts_stairs[facing=north] if score @s ts_stairs matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( North )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_stairs[facing=south] if score @s ts_stairs matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( South )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_stairs[facing=west] if score @s ts_stairs matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( West )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_stairs[facing=east] if score @s ts_stairs matches 1 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Facing","color":"white","bold":true},{"text":"( East )","color":"white","bold": true,"italic":true}]

execute if block ~ ~ ~ #ts_stick:ts_stairs[shape=straight] if score @s ts_stairs matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Shape","color":"white","bold":true},{"text":"( Straight )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_stairs[shape=inner_left] if score @s ts_stairs matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Shape","color":"white","bold":true},{"text":"( Inner_Left )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_stairs[shape=inner_right] if score @s ts_stairs matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Shape","color":"white","bold":true},{"text":"( Inner_Right )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_stairs[shape=outer_left] if score @s ts_stairs matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Shape","color":"white","bold":true},{"text":"( Inner_Right )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_stairs[shape=outer_right] if score @s ts_stairs matches 2 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Shape","color":"white","bold":true},{"text":"( Inner_Right )","color":"white","bold": true,"italic":true}]

execute if block ~ ~ ~ #ts_stick:ts_stairs[half=bottom] if score @s ts_stairs matches 3 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Half","color":"white","bold":true},{"text":"( Bottom )","color":"white","bold": true,"italic":true}]
execute if block ~ ~ ~ #ts_stick:ts_stairs[half=top] if score @s ts_stairs matches 3 run title @s actionbar [{"text":"Selecting: ","color":"white","bold":false},{"text":"Half","color":"white","bold":true},{"text":"( Bottom )","color":"white","bold": true,"italic":true}]

