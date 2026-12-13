scoreboard players add @s ts_trapdoor 1
execute if score @s ts_trapdoor matches 4.. run scoreboard players set @s ts_trapdoor 1

execute if score @s ts_trapdoor matches 1 if block ~ ~ ~ #minecraft:trapdoors[facing=north] run \
    title @s actionbar [{text:"Selecting: ",color:"white",bold:0b},{text:"Facing",color:"white",bold:1b},{text:"( North )",color:"white",bold:1b,italic:1b}]
execute if score @s ts_trapdoor matches 1 if block ~ ~ ~ #minecraft:trapdoors[facing=east] run \
    title @s actionbar [{text:"Selecting: ",color:"white",bold:0b},{text:"Facing",color:"white",bold:1b},{text:"( East )",color:"white",bold:1b,italic:1b}]
execute if score @s ts_trapdoor matches 1 if block ~ ~ ~ #minecraft:trapdoors[facing=west] run \
    title @s actionbar [{text:"Selecting: ",color:"white",bold:0b},{text:"Facing",color:"white",bold:1b},{text:"( West )",color:"white",bold:1b,italic:1b}]
execute if score @s ts_trapdoor matches 1 if block ~ ~ ~ #minecraft:trapdoors[facing=south] run \
    title @s actionbar [{text:"Selecting: ",color:"white",bold:0b},{text:"Facing",color:"white",bold:1b},{text:"( South )",color:"white",bold:1b,italic:1b}]

execute if score @s ts_trapdoor matches 2 if block ~ ~ ~ #minecraft:trapdoors[half=top] run \
    title @s actionbar [{text:"Selecting: ",color:"white",bold:0b},{text:"Half",color:"white",bold:1b},{text:"( Top )",color:"white",bold:1b,italic:1b}]
execute if score @s ts_trapdoor matches 2 if block ~ ~ ~ #minecraft:trapdoors[half=bottom] run \
    title @s actionbar [{text:"Selecting: ",color:"white",bold:0b},{text:"Half",color:"white",bold:1b},{text:"( Bottom )",color:"white",bold:1b,italic:1b}]

execute if score @s ts_trapdoor matches 3 if block ~ ~ ~ #minecraft:trapdoors[open=true] run \
    title @s actionbar [{text:"Selecting: ",color:"white",bold:0b},{text:"Open",color:"white",bold:1b},{text:"( True )",color:"white",bold:1b,italic:1b}]
execute if score @s ts_trapdoor matches 3 if block ~ ~ ~ #minecraft:trapdoors[open=false] run \
    title @s actionbar [{text:"Selecting: ",color:"white",bold:0b},{text:"Open",color:"white",bold:1b},{text:"( False )",color:"white",bold:1b,italic:1b}]

