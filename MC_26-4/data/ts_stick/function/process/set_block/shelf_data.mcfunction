$data merge block ~ ~ ~ {align_items_to_bottom:$(align_bottom)}

execute if data block ~ ~ ~ {align_items_to_bottom:0b} run title @s actionbar [{text:"Align_items_to_bottom: ",bold:1b},{text:"false",bold:1b}]
execute if data block ~ ~ ~ {align_items_to_bottom:1b} run title @s actionbar [{text:"Align_items_to_bottom: ",bold:1b},{text:"true",bold:1b}]

