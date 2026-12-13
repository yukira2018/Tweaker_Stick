scoreboard players add @s ts_bell 1
execute if score @s ts_bell matches 3.. run scoreboard players set @s ts_bell 1

execute if entity @s[scores={ts_bell=1}] if block ~ ~ ~ minecraft:bell[attachment=floor] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Attachment (floor)",bold:1b}]
execute if entity @s[scores={ts_bell=1}] if block ~ ~ ~ minecraft:bell[attachment=ceiling] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Attachment (ceiling)",bold:1b}]
execute if entity @s[scores={ts_bell=1}] if block ~ ~ ~ minecraft:bell[attachment=single_wall] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Attachment (single_wall)",bold:1b}]
execute if entity @s[scores={ts_bell=1}] if block ~ ~ ~ minecraft:bell[attachment=double_wall] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Attachment (double_wall)",bold:1b}]

execute if entity @s[scores={ts_bell=2}] if block ~ ~ ~ minecraft:bell[facing=north] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Facing (north)",bold:1b}]
execute if entity @s[scores={ts_bell=2}] if block ~ ~ ~ minecraft:bell[facing=south] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Facing (south)",bold:1b}]
execute if entity @s[scores={ts_bell=2}] if block ~ ~ ~ minecraft:bell[facing=west] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Facing (west)",bold:1b}]
execute if entity @s[scores={ts_bell=2}] if block ~ ~ ~ minecraft:bell[facing=east] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Facing (east)",bold:1b}]
