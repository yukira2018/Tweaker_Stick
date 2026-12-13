scoreboard players add @s ts_pumkin 1
execute if score @s ts_pumkin matches 3.. run scoreboard players set @s ts_pumkin 1

execute if entity @s[scores={ts_pumkin=1}] if block ~ ~ ~ minecraft:pumpkin_stem run title @s actionbar "Select Block = minecraft:pumpkin_stem"
execute if entity @s[scores={ts_pumkin=1}] if block ~ ~ ~ minecraft:melon_stem run title @s actionbar "Select Block = minecraft:melon_stem"
execute if entity @s[scores={ts_pumkin=1}] if block ~ ~ ~ minecraft:attached_pumpkin_stem run title @s actionbar "Select Block = minecraft:attached_pumpkin_stem"
execute if entity @s[scores={ts_pumkin=1}] if block ~ ~ ~ minecraft:attached_melon_stem run title @s actionbar "Select Block = minecraft:attached_melon_stem"

execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ minecraft:attached_melon_stem[facing=north] run title @s actionbar "Select minecraft:attached_melon_stem facing = North"
execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ minecraft:attached_melon_stem[facing=east] run title @s actionbar "Select minecraft:attached_melon_stem facing = East"
execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ minecraft:attached_melon_stem[facing=west] run title @s actionbar "Select minecraft:attached_melon_stem facing = West"
execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ minecraft:attached_melon_stem[facing=south] run title @s actionbar "Select minecraft:attached_melon_stem facing = South"

execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ minecraft:attached_pumpkin_stem[facing=north] run title @s actionbar "Select minecraft:attached_pumpkin_stem facing = North"
execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ minecraft:attached_pumpkin_stem[facing=east] run title @s actionbar "Select minecraft:attached_pumpkin_stem facing = East"
execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ minecraft:attached_pumpkin_stem[facing=west] run title @s actionbar "Select minecraft:attached_pumpkin_stem facing = West"
execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ minecraft:attached_pumpkin_stem[facing=south] run title @s actionbar "Select minecraft:attached_pumpkin_stem facing = South"

#execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ minecraft:pumpkin_stem run title @s actionbar "minecraft:pumpkin_stem doesn't have facing properties"
#execute if entity @s[scores={ts_pumkin=2}] if block ~ ~ ~ minecraft:melon_stem run title @s actionbar "minecraft:melon_stem doesn't have facing properties"
