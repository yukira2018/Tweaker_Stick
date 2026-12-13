tp @s ^ ^ ^0.1

#checks
execute unless block ~ ~ ~ #ts_stick:passthrough at @s run return run function ts_stick:raycast_v3/raycast/process with entity @s data.owner


scoreboard players remove @s ts_raycast 1
execute at @s unless score @s ts_raycast matches 0 run return run function ts_stick:raycast_v3/raycast/loop with entity @s data.owner
#say No Block has been Detected
$kill @e[tag=ts_block_select,nbt={data:{owner:{UUID:$(UUID)}}}]
kill @s