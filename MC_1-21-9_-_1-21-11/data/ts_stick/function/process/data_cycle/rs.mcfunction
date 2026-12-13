$execute if entity @s[scores={ts_rs=1}] if block ~ ~ ~ #ts_stick:ts_rs[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".rs.facing set value west
$execute if entity @s[scores={ts_rs=1}] if block ~ ~ ~ #ts_stick:ts_rs[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".rs.facing set value south
$execute if entity @s[scores={ts_rs=1}] if block ~ ~ ~ #ts_stick:ts_rs[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".rs.facing set value north
$execute if entity @s[scores={ts_rs=1}] if block ~ ~ ~ #ts_stick:ts_rs[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".rs.facing set value east

$execute if entity @s[scores={ts_rs=2}] if block ~ ~ ~ #ts_stick:ts_rs[face=ceiling] run data modify storage ts_stick:blockstatev4 players."$(UUID)".rs.face set value floor
$execute if entity @s[scores={ts_rs=2}] if block ~ ~ ~ #ts_stick:ts_rs[face=floor] run data modify storage ts_stick:blockstatev4 players."$(UUID)".rs.face set value wall
$execute if entity @s[scores={ts_rs=2}] if block ~ ~ ~ #ts_stick:ts_rs[face=wall] run data modify storage ts_stick:blockstatev4 players."$(UUID)".rs.face set value ceiling


$execute if entity @s[scores={ts_rs=1}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".rs.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".rs.facing
$execute if entity @s[scores={ts_rs=2}] run data modify storage ts_stick:blockstatev4 players."$(UUID)".rs.recent_state_face set from storage ts_stick:blockstatev4 players."$(UUID)".rs.face

$function ts_stick:process/set_block/rs with storage ts_stick:blockstatev4 players."$(UUID)".rs