scoreboard players add @s ts_bed 1
execute if score @s ts_bed matches 3.. run scoreboard players set @s ts_bed 1

execute if score @s ts_bed matches 1 if block ~ ~ ~ #ts_stick:beds[facing=north] run title @s actionbar [{text:"Selecting: "},{text:"Facing (North)",bold:1b}]
execute if score @s ts_bed matches 1 if block ~ ~ ~ #ts_stick:beds[facing=east] run title @s actionbar [{text:"Selecting: "},{text:"Facing (East)",bold:1b}]
execute if score @s ts_bed matches 1 if block ~ ~ ~ #ts_stick:beds[facing=west] run title @s actionbar [{text:"Selecting: "},{text:"Facing (West)",bold:1b}]
execute if score @s ts_bed matches 1 if block ~ ~ ~ #ts_stick:beds[facing=south] run title @s actionbar [{text:"Selecting: "},{text:"Facing (South)",bold:1b}]

execute if score @s ts_bed matches 2 if block ~ ~ ~ #ts_stick:beds[part=head] run title @s actionbar [{text:"Selecting: "},{text:"Part (Head)",bold:1b}]
execute if score @s ts_bed matches 2 if block ~ ~ ~ #ts_stick:beds[part=foot] run title @s actionbar [{text:"Selecting: "},{text:"Part (Foot)",bold:1b}]


