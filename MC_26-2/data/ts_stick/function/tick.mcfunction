
execute as @a if items entity @s weapon.mainhand minecraft:stick[custom_data~{tool:"ts_stick"}] at @s run function ts_stick:raycast_v3/raycast/start
execute as @a unless items entity @s weapon.mainhand minecraft:stick[custom_data~{tool:"ts_stick"}] at @s run function ts_stick:raycast_v3/block_selected/kill_entities with entity @s


#view selection
scoreboard players enable @a selection_view
execute as @a if score @s selection_view matches 2.. run scoreboard players reset @s selection_view

scoreboard players enable @a tweaker_stick_guide
execute as @a at @s if score @s tweaker_stick_guide matches 1.. run function ts_stick:tips/guide

execute as @a if items entity @s weapon.* stick[custom_data~{data:[{"tool_version":"v3.0"}]}] at @s run function ts_stick:tools/upgrade

scoreboard players enable @a copy_mode
execute as @a at @s if score @s copy_mode matches 1.. run function ts_stick:copy_mode/tool/check