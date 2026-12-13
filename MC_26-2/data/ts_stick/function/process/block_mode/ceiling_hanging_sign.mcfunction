scoreboard players add @s ts_ceiling_signs 1
execute if score @s ts_ceiling_signs matches 3.. run scoreboard players set @s ts_ceiling_signs 1

execute if entity @s[scores={ts_ceiling_signs=1}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[attached=false] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Attached (false)",bold:1b}]

execute if entity @s[scores={ts_ceiling_signs=1}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[attached=true] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Attached (true)",bold:1b}]

execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=1] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Rotation (1)",bold:1b}]

execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=2] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Rotation (2)",bold:1b}]
execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=3] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Rotation (3)",bold:1b}]
execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=4] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Rotation (4)",bold:1b}]
execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=5] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Rotation (5)",bold:1b}]
execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=6] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Rotation (6)",bold:1b}]
execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=7] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Rotation (7)",bold:1b}]
execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=8] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Rotation (8)",bold:1b}]
execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=9] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Rotation (9)",bold:1b}]
execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=10] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Rotation (10)",bold:1b}]
execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=11] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Rotation (11)",bold:1b}]
execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=12] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Rotation (12)",bold:1b}]
execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=13] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Rotation (13)",bold:1b}]
execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=14] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Rotation (14)",bold:1b}]
execute if entity @s[scores={ts_ceiling_signs=2}] if block ~ ~ ~ #ts_stick:ceiling_hanging_signs[rotation=15] run \
    title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Rotation (15)",bold:1b}]
