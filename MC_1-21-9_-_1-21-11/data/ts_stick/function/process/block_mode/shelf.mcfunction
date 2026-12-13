scoreboard players add @s ts_shelf 1
execute if score @s ts_shelf matches 5.. run scoreboard players set @s ts_shelf 1

execute if entity @s[scores={ts_shelf=1}] if block ~ ~ ~ #ts_stick:wooden_shelves[facing=north] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Facing (north)",bold:1b}]
execute if entity @s[scores={ts_shelf=1}] if block ~ ~ ~ #ts_stick:wooden_shelves[facing=east] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Facing (east)",bold:1b}]
execute if entity @s[scores={ts_shelf=1}] if block ~ ~ ~ #ts_stick:wooden_shelves[facing=west] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Facing (west)",bold:1b}]
execute if entity @s[scores={ts_shelf=1}] if block ~ ~ ~ #ts_stick:wooden_shelves[facing=south] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Facing (south)",bold:1b}]

execute if entity @s[scores={ts_shelf=2}] if data block ~ ~ ~ {align_items_to_bottom:0b} run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Align_Items_to_Bottom (false)",bold:1b}]
execute if entity @s[scores={ts_shelf=2}] if data block ~ ~ ~ {align_items_to_bottom:1b} run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Align_Items_to_Bottom (true)",bold:1b}]

execute if entity @s[scores={ts_shelf=4}] if block ~ ~ ~ #ts_stick:wooden_shelves[side_chain=unconnected] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Side_Chain (unconnected)",bold:1b}]
execute if entity @s[scores={ts_shelf=4}] if block ~ ~ ~ #ts_stick:wooden_shelves[side_chain=left] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Side_Chain (left)",bold:1b}]
execute if entity @s[scores={ts_shelf=4}] if block ~ ~ ~ #ts_stick:wooden_shelves[side_chain=center] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Side_Chain (center)",bold:1b}]
execute if entity @s[scores={ts_shelf=4}] if block ~ ~ ~ #ts_stick:wooden_shelves[side_chain=right] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Side_Chain (right)",bold:1b}]

execute if entity @s[scores={ts_shelf=3}] if block ~ ~ ~ #ts_stick:wooden_shelves[powered=false] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Powered (false)",bold:1b}]
execute if entity @s[scores={ts_shelf=3}] if block ~ ~ ~ #ts_stick:wooden_shelves[powered=true] run title @s actionbar [{text:"Selecting: ",bold:0b},{text:"Powered (true)",bold:1b}]
