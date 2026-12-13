scoreboard players add @s ts_piston 1
execute if score @s ts_piston matches 3.. run scoreboard players set @s ts_piston 1

execute if score @s ts_piston matches 1 if block ~ ~ ~ #ts_stick:piston[extended=false] run \
    title @s actionbar [{ "text": "Selecting: ", "color": "white", "bold": false},{ "text": "Extended", "color": "white", "bold": true},{ "text": "( False )", "color": "white", "bold": true, "italic": true}]
execute if score @s ts_piston matches 1 if block ~ ~ ~ #ts_stick:piston[extended=true] run \
    title @s actionbar [{ "text": "Selecting: ", "color": "white", "bold": false},{ "text": "Extended", "color": "white", "bold": true},{ "text": "( True )", "color": "white", "bold": true, "italic": true}]

execute if score @s ts_piston matches 2 if block ~ ~ ~ #ts_stick:piston[facing=up] run \
    title @s actionbar [{ "text": "Selecting: ", "color": "white", "bold": false},{ "text": "Facing", "color": "white", "bold": true},{ "text": "( Up )", "color": "white", "bold": true, "italic": true}]
execute if score @s ts_piston matches 2 if block ~ ~ ~ #ts_stick:piston[facing=down] run \
    title @s actionbar [{ "text": "Selecting: ", "color": "white", "bold": false},{ "text": "Facing", "color": "white", "bold": true},{ "text": "( Down )", "color": "white", "bold": true, "italic": true}]
execute if score @s ts_piston matches 2 if block ~ ~ ~ #ts_stick:piston[facing=north] run \
    title @s actionbar [{ "text": "Selecting: ", "color": "white", "bold": false},{ "text": "Facing", "color": "white", "bold": true},{ "text": "( North )", "color": "white", "bold": true, "italic": true}]
execute if score @s ts_piston matches 2 if block ~ ~ ~ #ts_stick:piston[facing=east] run \
    title @s actionbar [{ "text": "Selecting: ", "color": "white", "bold": false},{ "text": "Facing", "color": "white", "bold": true},{ "text": "( East )", "color": "white", "bold": true, "italic": true}]
execute if score @s ts_piston matches 2 if block ~ ~ ~ #ts_stick:piston[facing=west] run \
    title @s actionbar [{ "text": "Selecting: ", "color": "white", "bold": false},{ "text": "Facing", "color": "white", "bold": true},{ "text": "( West )", "color": "white", "bold": true, "italic": true}]
execute if score @s ts_piston matches 2 if block ~ ~ ~ #ts_stick:piston[facing=south] run \
    title @s actionbar [{ "text": "Selecting: ", "color": "white", "bold": false},{ "text": "Facing", "color": "white", "bold": true},{ "text": "( South )", "color": "white", "bold": true, "italic": true}]
