scoreboard players add @s ts_fence 1
execute if score @s ts_fence matches 5.. run scoreboard players set @s ts_fence 1


execute if block ~ ~ ~ #minecraft:fences[east=true] if score @s ts_fence matches 1 run title @s actionbar [{ "text": "Selecting: ", "color": "white", "bold": false},{ "text": "East", "color": "white", "bold": true},{ "text": "( True )", "color": "white", "bold": true, "italic": true}]
execute if block ~ ~ ~ #minecraft:fences[east=false] if score @s ts_fence matches 1 run title @s actionbar [{ "text": "Selecting: ", "color": "white", "bold": false},{ "text": "East", "color": "white", "bold": true},{ "text": "( False )", "color": "white", "bold": true, "italic": true}]
execute if block ~ ~ ~ #minecraft:fences[west=true] if score @s ts_fence matches 2 run title @s actionbar [{ "text": "Selecting: ", "color": "white", "bold": false},{ "text": "West", "color": "white", "bold": true},{ "text": "( True )", "color": "white", "bold": true, "italic": true}]
execute if block ~ ~ ~ #minecraft:fences[west=false] if score @s ts_fence matches 2 run title @s actionbar [{ "text": "Selecting: ", "color": "white", "bold": false},{ "text": "West", "color": "white", "bold": true},{ "text": "( False )", "color": "white", "bold": true, "italic": true}]
execute if block ~ ~ ~ #minecraft:fences[north=true] if score @s ts_fence matches 3 run title @s actionbar [{ "text": "Selecting: ", "color": "white", "bold": false},{ "text": "North", "color": "white", "bold": true},{ "text": "( True )", "color": "white", "bold": true, "italic": true}]
execute if block ~ ~ ~ #minecraft:fences[north=false] if score @s ts_fence matches 3 run title @s actionbar [{ "text": "Selecting: ", "color": "white", "bold": false},{ "text": "North", "color": "white", "bold": true},{ "text": "( False )", "color": "white", "bold": true, "italic": true}]
execute if block ~ ~ ~ #minecraft:fences[south=true] if score @s ts_fence matches 4 run title @s actionbar [{ "text": "Selecting: ", "color": "white", "bold": false},{ "text": "South", "color": "white", "bold": true},{ "text": "( True )", "color": "white", "bold": true, "italic": true}]
execute if block ~ ~ ~ #minecraft:fences[south=false] if score @s ts_fence matches 4 run title @s actionbar [{ "text": "Selecting: ", "color": "white", "bold": false},{ "text": "South", "color": "white", "bold": true},{ "text": "( False )", "color": "white", "bold": true, "italic": true}]

