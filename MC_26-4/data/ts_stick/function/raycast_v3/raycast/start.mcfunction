#function forceplace:block_selected/kill_entities with entity @s
summon marker ~ ~ ~ {Tags:["ray"]}
data modify entity @n[type=marker,tag=ray] data.owner.UUID set from entity @s UUID
execute anchored eyes rotated as @s run tp @n[type=marker,tag=ray] ^ ^ ^ ~ ~
scoreboard players add @n[type=marker,tag=ray] ts_raycast 49
execute as @n[type=marker,tag=ray] at @s run function ts_stick:raycast_v3/raycast/loop with entity @s data.owner