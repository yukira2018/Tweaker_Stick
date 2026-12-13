
#tellraw @a "cycle"

$execute store result score @s ts_sign_rotator run data get storage ts_stick:pack_data players."$(UUID)".standing_sign.rotation
scoreboard players add @s ts_sign_rotator 1
execute if score @s ts_sign_rotator matches 16.. run scoreboard players set @s ts_sign_rotator 0
$execute store result storage ts_stick:pack_data players."$(UUID)".standing_sign.rotation int 1 run scoreboard players get @s ts_sign_rotator

$data modify storage ts_stick:pack_data players."$(UUID)".standing_sign.recent_state set from storage ts_stick:pack_data players."$(UUID)".standing_sign.rotation

$function ts_stick:process/set_block/standing_sign with storage ts_stick:pack_data players."$(UUID)".standing_sign
