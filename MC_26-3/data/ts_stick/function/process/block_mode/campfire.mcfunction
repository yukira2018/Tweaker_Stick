scoreboard players add @s ts_campfire 1
execute if score @s ts_campfire matches 4.. run scoreboard players set @s ts_campfire 1

execute if score @s ts_campfire matches 1 if block ~ ~ ~ #minecraft:campfires[facing=north] run title @s actionbar [{text:"Selecting: "},{text:"Facing (North)",bold:1b}]
execute if score @s ts_campfire matches 1 if block ~ ~ ~ #minecraft:campfires[facing=east] run title @s actionbar [{text:"Selecting: "},{text:"Facing (East)",bold:1b}]
execute if score @s ts_campfire matches 1 if block ~ ~ ~ #minecraft:campfires[facing=west] run title @s actionbar [{text:"Selecting: "},{text:"Facing (West)",bold:1b}]
execute if score @s ts_campfire matches 1 if block ~ ~ ~ #minecraft:campfires[facing=south] run title @s actionbar [{text:"Selecting: "},{text:"Facing (South)",bold:1b}]

execute if score @s ts_campfire matches 2 if block ~ ~ ~ #minecraft:campfires[lit=true] run title @s actionbar [{text:"Selecting: "},{text:"Lit (True)",bold:1b}]
execute if score @s ts_campfire matches 2 if block ~ ~ ~ #minecraft:campfires[lit=false] run title @s actionbar [{text:"Selecting: "},{text:"Lit (False)",bold:1b}]

execute if score @s ts_campfire matches 3 if block ~ ~ ~ #minecraft:campfires[signal_fire=true] run title @s actionbar [{text:"Selecting: "},{text:"Signal_fire (True)",bold:1b}]
execute if score @s ts_campfire matches 3 if block ~ ~ ~ #minecraft:campfires[signal_fire=false] run title @s actionbar [{text:"Selecting: "},{text:"Signal_fire (False)",bold:1b}]

