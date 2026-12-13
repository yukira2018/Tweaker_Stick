data modify storage ts_stick:pack_data check_data.playerUUID0 set from entity @s UUID[0]
data modify storage ts_stick:pack_data check_data.playerUUID1 set from entity @s UUID[1]
data modify storage ts_stick:pack_data check_data.playerUUID2 set from entity @s UUID[2]
data modify storage ts_stick:pack_data check_data.playerUUID3 set from entity @s UUID[3]

$data modify storage ts_stick:pack_data check_data.key set value "$(key)"

function ts_stick:tools/player_data/display with storage ts_stick:pack_data check_data
#$tellraw @p {storage:"ts_stick:pack_data",nbt:"players.\"$(UUID)\""}