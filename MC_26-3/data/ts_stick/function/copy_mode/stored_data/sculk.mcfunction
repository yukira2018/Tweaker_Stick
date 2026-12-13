$execute if block ~ ~ ~ minecraft:sculk_catalyst[bloom=true] run data modify storage ts_stick:blockstatev4 players."$(UUID)".sculk.bloom set value "false"
$execute if block ~ ~ ~ minecraft:sculk_catalyst[bloom=false] run data modify storage ts_stick:blockstatev4 players."$(UUID)".sculk.bloom set value "true"


$function ts_stick:process/set_block/sculk with storage ts_stick:blockstatev4 players."$(UUID)".sculk